import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';
import '../../services/interview_service.dart';
import '../../services/auth_service.dart';
import '../outputs/outputs_screen.dart';

class InterviewScreen extends ConsumerStatefulWidget {
  const InterviewScreen({super.key});

  @override
  ConsumerState<InterviewScreen> createState() => _InterviewScreenState();
}

class _InterviewScreenState extends ConsumerState<InterviewScreen> {
  String? _topicFocus;
  String? _questionText;
  String? _questionAudioUrl;
  bool _isLoading = true;
  bool _isRecording = false;
  String? _recordingPath;
  final _audioPlayer = AudioPlayer();
  final _audioRecorder = AudioRecorder();

  @override
  void initState() {
    super.initState();
    _startInterview();
  }

  Future<void> _startInterview() async {
    try {
      final service = ref.read(interviewServiceProvider.notifier);
      
      // 1. Select Topic
      final topicData = await service.selectTopicFocus();
      setState(() => _topicFocus = topicData['topic_focus']);

      // 2. Generate Question
      final questionData = await service.generateInterviewQuestion(_topicFocus!);
      setState(() => _questionText = questionData['question_text']);

      // 3. TTS
      final audioUrl = await service.ttsQuestion(_questionText!);
      setState(() {
        _questionAudioUrl = audioUrl;
        _isLoading = false;
      });

      // 4. Play Audio
      await _audioPlayer.play(UrlSource(audioUrl));

    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _toggleRecording() async {
    if (_isRecording) {
      final path = await _audioRecorder.stop();
      setState(() {
        _isRecording = false;
        _recordingPath = path;
      });
    } else {
      if (await Permission.microphone.request().isGranted) {
        final dir = await getApplicationDocumentsDirectory();
        final path = '${dir.path}/${const Uuid().v4()}.m4a';
        
        await _audioRecorder.start(const RecordConfig(), path: path);
        setState(() => _isRecording = true);
      }
    }
  }

  Future<void> _submitAnswer() async {
    if (_recordingPath == null) return;

    setState(() => _isLoading = true);
    try {
      final user = ref.read(firebaseAuthProvider).currentUser;
      if (user == null) return;

      // Upload to Storage
      final file = File(_recordingPath!);
      final refPath = 'answers/${user.uid}/${const Uuid().v4()}.m4a';
      final storageRef = FirebaseStorage.instance.ref().child(refPath);
      await storageRef.putFile(file);
      final gcsUri = 'gs://${storageRef.bucket}/$refPath'; // Construct GS URI

      // Transcribe
      final service = ref.read(interviewServiceProvider.notifier);
      final transcript = await service.transcribeAnswer(gcsUri);

      // Extract Outputs
      final outputs = await service.extractOutputs(transcript, _topicFocus!);
      
      // Navigate to Outputs Screen
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => OutputsScreen(outputs: outputs),
          ),
        );
      }

    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _audioRecorder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Interview')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _topicFocus ?? '',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    _questionText ?? '',
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  if (_recordingPath == null)
                    GestureDetector(
                      onTap: _toggleRecording,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _isRecording ? Colors.red : Theme.of(context).primaryColor,
                        ),
                        child: Icon(
                          _isRecording ? Icons.stop : Icons.mic,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                    )
                  else
                    Column(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.green, size: 64),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: _submitAnswer,
                          child: const Text('Process Answer'),
                        ),
                        TextButton(
                          onPressed: () => setState(() => _recordingPath = null),
                          child: const Text('Record Again'),
                        ),
                      ],
                    ),
                ],
              ),
            ),
    );
  }
}
