import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import '../../services/signal_service.dart';
import '../../models/signal.dart';

class CaptureScreen extends ConsumerStatefulWidget {
  const CaptureScreen({super.key});

  @override
  ConsumerState<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends ConsumerState<CaptureScreen> {
  final _textController = TextEditingController();
  bool _isIngesting = false;

  Future<void> _ingestText() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    setState(() => _isIngesting = true);
    try {
      await ref.read(signalServiceProvider.notifier).ingestSignal(
            type: 'text',
            rawText: text,
            source: 'manual',
          );
      _textController.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Signal captured!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isIngesting = false);
    }
  }

  Future<void> _pasteAndIngest() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (data?.text != null) {
      _textController.text = data!.text!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final signalsAsync = ref.watch(signalServiceProvider.notifier).watchSignals(); // This is wrong usage, need to fix provider

    return Scaffold(
      appBar: AppBar(title: const Text('Capture')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _textController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Paste a URL or type a thought...',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    IconButton(
                      onPressed: _pasteAndIngest,
                      icon: const Icon(Icons.paste),
                      tooltip: 'Paste',
                    ),
                    const Spacer(),
                    if (_isIngesting)
                      const CircularProgressIndicator()
                    else
                      FilledButton(
                        onPressed: _ingestText,
                        child: const Text('Capture'),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: Consumer(
              builder: (context, ref, child) {
                // Correct usage of stream provider if I had one, but I defined a method in class provider.
                // I should change SignalService to be a stream provider or use a separate provider for the stream.
                // For now, I'll just call the method directly in a StreamBuilder or refactor the service.
                // Let's refactor the service in the next step to expose a stream provider.
                // For now, I will use a StreamBuilder wrapper.
                return StreamBuilder<List<Signal>>(
                  stream: ref.read(signalServiceProvider.notifier).watchSignals(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    }
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final signals = snapshot.data!;
                    if (signals.isEmpty) {
                      return const Center(child: Text('No signals yet.'));
                    }
                    return ListView.builder(
                      itemCount: signals.length,
                      itemBuilder: (context, index) {
                        final signal = signals[index];
                        return ListTile(
                          leading: Icon(_getIconForType(signal.type)),
                          title: Text(signal.aiSummary ?? signal.rawText ?? 'No content', maxLines: 1, overflow: TextOverflow.ellipsis),
                          subtitle: Text(signal.createdAt.toString()), // Format this better
                          trailing: Text('${signal.aiRelevanceScore ?? 0}%'),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'url': return Icons.link;
      case 'text': return Icons.text_fields;
      case 'screenshot': return Icons.image;
      case 'voice': return Icons.mic;
      default: return Icons.article;
    }
  }
}
