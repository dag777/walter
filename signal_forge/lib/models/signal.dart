import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'converters.dart';

part 'signal.freezed.dart';
part 'signal.g.dart';

@freezed
class Signal with _$Signal {
  const factory Signal({
    required String id,
    required String type, // 'url' | 'text' | 'screenshot' | 'voice' | 'mixed'
    String? source,
    String? url,
    @JsonKey(name: 'raw_text') String? rawText,
    @JsonKey(name: 'storage_paths') List<String>? storagePaths,
    @JsonKey(name: 'ai_summary') String? aiSummary,
    @JsonKey(name: 'ai_topics') List<String>? aiTopics,
    @JsonKey(name: 'ai_relevance_score') double? aiRelevanceScore,
    @TimestampConverter() required DateTime createdAt,
    required String status, // 'new' | 'used' | 'archived'
    required String userId,
  }) = _Signal;

  factory Signal.fromJson(Map<String, dynamic> json) => _$SignalFromJson(json);
}
