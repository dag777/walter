// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'draft.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Draft _$DraftFromJson(Map<String, dynamic> json) => _Draft(
  id: json['id'] as String,
  createdAt: const TimestampConverter().fromJson(
    json['createdAt'] as Timestamp,
  ),
  thesis: json['thesis'] as String,
  quote: json['quote'] as String,
  hooks: (json['hooks'] as List<dynamic>).map((e) => e as String).toList(),
  xDraft: json['x_draft'] as String,
  linkedinDraft: json['linkedin_draft'] as String,
  altAngles: (json['alt_angles'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  pillar: json['pillar'] as String,
  suggestedPostTime: json['suggested_post_time'] as String,
  status: json['status'] as String,
  publishedLink: json['published_link'] as String?,
  userId: json['userId'] as String,
);

Map<String, dynamic> _$DraftToJson(_Draft instance) => <String, dynamic>{
  'id': instance.id,
  'createdAt': const TimestampConverter().toJson(instance.createdAt),
  'thesis': instance.thesis,
  'quote': instance.quote,
  'hooks': instance.hooks,
  'x_draft': instance.xDraft,
  'linkedin_draft': instance.linkedinDraft,
  'alt_angles': instance.altAngles,
  'pillar': instance.pillar,
  'suggested_post_time': instance.suggestedPostTime,
  'status': instance.status,
  'published_link': instance.publishedLink,
  'userId': instance.userId,
};
