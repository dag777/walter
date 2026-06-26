// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Session _$SessionFromJson(Map<String, dynamic> json) => _Session(
  id: json['id'] as String,
  createdAt: const TimestampConverter().fromJson(
    json['createdAt'] as Timestamp,
  ),
  topicFocus: json['topic_focus'] as String,
  primaryQuestion: json['primary_question'] as String,
  followupQuestion: json['followup_question'] as String?,
  questionAudioPath: json['question_audio_path'] as String?,
  answerAudioPath: json['answer_audio_path'] as String?,
  transcript: json['transcript'] as String?,
  linkedSignalIds: (json['linked_signal_ids'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  outputsDraftId: json['outputs_draft_id'] as String?,
  userId: json['userId'] as String,
);

Map<String, dynamic> _$SessionToJson(_Session instance) => <String, dynamic>{
  'id': instance.id,
  'createdAt': const TimestampConverter().toJson(instance.createdAt),
  'topic_focus': instance.topicFocus,
  'primary_question': instance.primaryQuestion,
  'followup_question': instance.followupQuestion,
  'question_audio_path': instance.questionAudioPath,
  'answer_audio_path': instance.answerAudioPath,
  'transcript': instance.transcript,
  'linked_signal_ids': instance.linkedSignalIds,
  'outputs_draft_id': instance.outputsDraftId,
  'userId': instance.userId,
};
