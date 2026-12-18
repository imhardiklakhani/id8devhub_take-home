import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/network_info.dart';
import '../../domain/repositories/visits_repository.dart';
import '../../domain/usecases/sync_pending_visits.dart';
import '../../domain/usecases/retry_failed_visits.dart';
import 'sync_state.dart';

class SyncCubit extends Cubit<SyncState> {
  final SyncPendingVisits sync;
  final RetryFailedVisits retry;
  final NetworkInfo network;
  SyncCubit(this.sync, this.retry, this.network) : super(SyncInitial());
  StreamSubscription<bool>? _listener;
  bool _again = false;
  void start() {
    bool? previous;
    _listener = network.changes.listen(
      (connected) {
        if (connected && previous == false) request();
        previous = connected;
      },
      onError: (Object error) {
        if (!isClosed && state is! SyncInProgress) {
          emit(const SyncError('Connectivity unavailable. Try Sync Now.'));
        }
      },
    );
    run();
  }

  // New records or restored connectivity during a queue need a fresh snapshot.
  void request() {
    if (state is SyncInProgress) {
      _again = true;
    } else if (!isClosed) {
      run();
    }
  }

  @override
  Future<void> close() async {
    await _listener?.cancel();
    await super.close();
  }

  Future<void> run({bool failedOnly = false}) async {
    if (state is SyncInProgress) return;
    emit(SyncInProgress());
    try {
      if (!await network.online()) throw const Offline();
      void progress(int i, int total) {
        if (!isClosed) emit(SyncInProgress(i, total));
      }

      final failures = await (failedOnly ? retry(progress) : sync(progress));
      if (!isClosed) emit(SyncCompleted(failures));
    } on Offline {
      if (!isClosed) emit(SyncError('Offline. Visits stay on this device.'));
    } catch (_) {
      if (!isClosed) emit(SyncError('Sync interrupted. Try again.'));
    } finally {
      if (_again && !isClosed) {
        _again = false;
        await run();
      }
    }
  }
}
