import 'package:equatable/equatable.dart';

import '../../domain/entities/visit.dart';

sealed class VisitsState extends Equatable {
  const VisitsState();
  @override
  List<Object?> get props => [];
}

class VisitsInitial extends VisitsState {}

class VisitsLoading extends VisitsState {}

class VisitsError extends VisitsState {}

class VisitsLoaded extends VisitsState {
  final List<Visit> items;
  VisitsLoaded(List<Visit> data) : items = List.unmodifiable(data);
  int count(String status) => items.where((v) => v.syncStatus == status).length;
  @override
  List<Object?> get props => [items];
}
