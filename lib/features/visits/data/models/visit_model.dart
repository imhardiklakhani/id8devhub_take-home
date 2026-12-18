import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/visit.dart';
part 'visit_model.g.dart';

@JsonSerializable(dateTimeUtc: true)
class VisitModel extends Visit {
  const VisitModel({
    required super.id,
    required super.shopName,
    required super.outcome,
    super.note,
    required super.createdAt,
    required super.syncStatus,
    required super.retryCount,
    super.lastSyncAttempt,
  });
  factory VisitModel.fromJson(Map<String, dynamic> json) =>
      _$VisitModelFromJson(json);
  Map<String, dynamic> payload() => _$VisitModelToJson(this)
    ..remove('retryCount')
    ..remove('lastSyncAttempt')
    ..remove('syncStatus');
  factory VisitModel.row(Map<String, Object?> row) {
    String? iso(Object? n) => n == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(
            n as int,
            isUtc: true,
          ).toIso8601String();
    return VisitModel.fromJson({
      ...row,
      'createdAt': iso(row['createdAt']),
      'lastSyncAttempt': iso(row['lastSyncAttempt']),
    });
  }
}
