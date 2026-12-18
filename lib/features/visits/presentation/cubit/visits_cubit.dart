import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/add_visit.dart';
import '../../domain/usecases/get_today_visits.dart';
import 'visits_state.dart';

class VisitsCubit extends Cubit<VisitsState> {
  final AddVisit add;
  final GetTodayVisits today;
  VisitsCubit(this.add, this.today) : super(VisitsInitial());
  Timer? _midnight;
  @override
  Future<void> close() {
    _midnight?.cancel();
    return super.close();
  }

  int _generation = 0;
  Future<void> load() async {
    if (isClosed) return;
    final now = DateTime.now();
    _midnight?.cancel();
    _midnight = Timer(
      DateTime(now.year, now.month, now.day + 1).difference(now),
      () {
        if (!isClosed) {
          emit(VisitsLoading());
          load();
        }
      },
    );
    final generation = ++_generation;
    if (state is! VisitsLoaded) emit(VisitsLoading());
    try {
      final items = await today();
      if (!isClosed && generation == _generation) emit(VisitsLoaded(items));
    } catch (_) {
      if (!isClosed && generation == _generation) emit(VisitsError());
    }
  }

  Future<bool> save(String name, String outcome, String note) async {
    try {
      await add(name, outcome, note);
    } catch (_) {
      return false;
    }
    if (!isClosed) await load();
    return true;
  }
}
