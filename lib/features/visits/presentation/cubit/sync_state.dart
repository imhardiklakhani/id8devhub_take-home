import 'package:equatable/equatable.dart';

sealed class SyncState extends Equatable {
  const SyncState();
  @override
  List<Object?> get props => [];
}

class SyncInitial extends SyncState {}

class SyncInProgress extends SyncState {
  final int done, total;
  const SyncInProgress([this.done = 0, this.total = 0]);
  @override
  List<Object?> get props => [done, total];
}

class SyncCompleted extends SyncState {
  final int failures;
  const SyncCompleted(this.failures);
  @override
  List<Object?> get props => [failures];
}

class SyncError extends SyncState {
  final String message;
  const SyncError(this.message);
  @override
  List<Object?> get props => [message];
}
