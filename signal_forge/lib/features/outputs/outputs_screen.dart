import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OutputsScreen extends StatelessWidget {
  final Map<String, dynamic> outputs;

  const OutputsScreen({super.key, required this.outputs});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Outputs')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSection(context, 'Thesis', outputs['thesis']),
          _buildSection(context, 'Quote', outputs['quote']),
          _buildSection(context, 'Hooks', (outputs['hooks'] as List).join('\n\n')),
          _buildSection(context, 'X Draft', outputs['x_draft']),
          _buildSection(context, 'LinkedIn Draft', outputs['linkedin_draft']),
          _buildSection(context, 'Alt Angles', (outputs['alt_angles'] as List).join('\n\n')),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                IconButton(
                  icon: const Icon(Icons.copy, size: 20),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: content));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$title copied!')),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(content),
          ],
        ),
      ),
    );
  }
}
