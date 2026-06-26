import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/signal.dart';
import 'auth_service.dart';

part 'signal_service.g.dart';

@riverpod
class SignalService extends _$SignalService {
  @override
  void build() {}

  Future<void> ingestSignal({
    required String type,
    String? rawText,
    String? url,
    String? source,
  }) async {
    try {
      final functions = FirebaseFunctions.instance;
      final result = await functions.httpsCallable('ingestSignal').call({
        'type': type,
        'raw_text': rawText,
        'url': url,
        'source': source,
      });
      // result.data contains the analysis
    } catch (e) {
      throw Exception('Failed to ingest signal: $e');
    }
  }

  Stream<List<Signal>> watchSignals() {
    final user = ref.read(firebaseAuthProvider).currentUser;
    if (user == null) return Stream.value([]);

    return FirebaseFirestore.instance
        .collection('users/${user.uid}/signals')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Signal.fromJson({...doc.data(), 'id': doc.id}))
            .toList());
  }
}
