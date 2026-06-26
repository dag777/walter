import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'converters.dart';

part 'session.freezed.dart';
part 'session.g.dart';

@freezed
class Session with _$Session {
  const factory Session({
    required String id,
    @TimestampConverter() required DateTime createdAt,
    @JsonKey(name: 'topic_focus') required String topicFocus,
    @JsonKey(name: 'primary_question') required String primaryQuestion,
    @JsonKey(name: 'followup_question') String? followupQuestion,
    @JsonKey(name: 'question_audio_path') String? questionAudioPath,
    @JsonKey(name: 'answer_audio_path') String? answerAudioPath,
    String? transcript,
    @JsonKey(name: 'linked_signal_ids') required List<String> linkedSignalIds,
    @JsonKey(name: 'outputs_draft_id') String? outputsDraftId,
    required String userId,
  }) = _Session;

  factory Session.fromJson(Map<String, dynamic> json) => _$SessionFromJson(json);
}
