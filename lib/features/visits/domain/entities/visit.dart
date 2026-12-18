import 'package:equatable/equatable.dart';

class Visit extends Equatable {
  static const outcomes = [
    'Successful',
    'Shop Closed',
    'Owner Not Available',
    'Follow-up Required',
  ];
  final String id, shopName, outcome, syncStatus;
  final String? note;
  final DateTime createdAt;
  final int retryCount;
  final DateTime? lastSyncAttempt;
  const Visit({
    required this.id,
    required this.shopName,
    required this.outcome,
    this.note,
    required this.createdAt,
    this.syncStatus = 'pending',
    this.retryCount = 0,
    this.lastSyncAttempt,
  });
  @override
  List<Object?> get props => [
    id,
    shopName,
    outcome,
    note,
    createdAt,
    syncStatus,
    retryCount,
    lastSyncAttempt,
  ];
}
