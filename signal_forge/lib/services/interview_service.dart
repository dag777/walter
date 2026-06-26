import 'package:cloud_functions/cloud_functions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'interview_service.g.dart';

@riverpod
class InterviewService extends _$InterviewService {
  @override
  void build() {}

  Future<Map<String, dynamic>> selectTopicFocus() async {
    final result = await FirebaseFunctions.instance.httpsCallable('selectTopicFocus').call();
    return Map<String, dynamic>.from(result.data);
  }

  Future<Map<String, dynamic>> generateInterviewQuestion(String topicFocus) async {
    final result = await FirebaseFunctions.instance.httpsCallable('generateInterviewQuestion').call({
      'topic_focus': topicFocus,
    });
    return Map<String, dynamic>.from(result.data);
  }

  Future<String> ttsQuestion(String questionText) async {
    final result = await FirebaseFunctions.instance.httpsCallable('ttsQuestion').call({
      'question_text': questionText,
    });
    return result.data['audio_path'] as String;
  }

  Future<String> transcribeAnswer(String gcsUri) async {
    final result = await FirebaseFunctions.instance.httpsCallable('transcribeAnswer').call({
      'gcs_uri': gcsUri,
    });
    return result.data['transcript'] as String;
  }

  Future<Map<String, dynamic>> extractOutputs(String transcript, String topicFocus) async {
    final result = await FirebaseFunctions.instance.httpsCallable('extractOutputs').call({
      'transcript': transcript,
      'topic_focus': topicFocus,
    });
    return Map<String, dynamic>.from(result.data);
  }
}
