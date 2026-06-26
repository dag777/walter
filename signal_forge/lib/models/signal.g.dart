// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Signal _$SignalFromJson(Map<String, dynamic> json) => _Signal(
  id: json['id'] as String,
  type: json['type'] as String,
  source: json['source'] as String?,
  url: json['url'] as String?,
  rawText: json['raw_text'] as String?,
  storagePaths: (json['storage_paths'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  aiSummary: json['ai_summary'] as String?,
  aiTopics: (json['ai_topics'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  aiRelevanceScore: (json['ai_relevance_score'] as num?)?.toDouble(),
  createdAt: const TimestampConverter().fromJson(
    json['createdAt'] as Timestamp,
  ),
  status: json['status'] as String,
  userId: json['userId'] as String,
);

Map<String, dynamic> _$SignalToJson(_Signal instance) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'source': instance.source,
  'url': instance.url,
  'raw_text': instance.rawText,
  'storage_paths': instance.storagePaths,
  'ai_summary': instance.aiSummary,
  'ai_topics': instance.aiTopics,
  'ai_relevance_score': instance.aiRelevanceScore,
  'createdAt': const TimestampConverter().toJson(instance.createdAt),
  'status': instance.status,
  'userId': instance.userId,
};
