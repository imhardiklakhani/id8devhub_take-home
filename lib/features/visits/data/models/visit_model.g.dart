// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisitModel _$VisitModelFromJson(Map<String, dynamic> json) => VisitModel(
  id: json['id'] as String,
  shopName: json['shopName'] as String,
  outcome: json['outcome'] as String,
  note: json['note'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  syncStatus: json['syncStatus'] as String,
  retryCount: (json['retryCount'] as num).toInt(),
  lastSyncAttempt: json['lastSyncAttempt'] == null
      ? null
      : DateTime.parse(json['lastSyncAttempt'] as String),
);

Map<String, dynamic> _$VisitModelToJson(VisitModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'shopName': instance.shopName,
      'outcome': instance.outcome,
      'syncStatus': instance.syncStatus,
      'note': instance.note,
      'createdAt': instance.createdAt.toUtc().toIso8601String(),
      'retryCount': instance.retryCount,
      'lastSyncAttempt': instance.lastSyncAttempt?.toUtc().toIso8601String(),
    };
