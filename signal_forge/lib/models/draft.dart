import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'converters.dart';

part 'draft.freezed.dart';
part 'draft.g.dart';

@freezed
class Draft with _$Draft {
  const factory Draft({
    required String id,
    @TimestampConverter() required DateTime createdAt,
    required String thesis,
    required String quote,
    required List<String> hooks,
    @JsonKey(name: 'x_draft') required String xDraft,
    @JsonKey(name: 'linkedin_draft') required String linkedinDraft,
    @JsonKey(name: 'alt_angles') required List<String> altAngles,
    required String pillar,
    @JsonKey(name: 'suggested_post_time') required String suggestedPostTime,
    required String status, // 'drafted' | 'edited' | 'published'
    @JsonKey(name: 'published_link') String? publishedLink,
    required String userId,
  }) = _Draft;

  factory Draft.fromJson(Map<String, dynamic> json) => _$DraftFromJson(json);
}
