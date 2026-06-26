import 'package:flutter/material.dart';
import '../interview/interview_screen.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Today'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildStreakCard(context),
          const SizedBox(height: 24),
          Text(
            'Daily Ritual',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          _buildRitualStep(
            context,
            title: 'Capture Signals',
            subtitle: 'Share links, thoughts, or screenshots',
            isCompleted: false,
            onTap: () {
              // Navigate to Capture
            },
          ),
          _buildRitualStep(
            context,
            title: 'Daily Interview',
            subtitle: 'Answer one deep question (60s)',
            isCompleted: false,
            isActionable: true,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InterviewScreen()),
              );
            },
          ),
          _buildRitualStep(
            context,
            title: 'Review Outputs',
            subtitle: 'Edit and ship your post',
            isCompleted: false,
            onTap: () {
              // Navigate to Outputs
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Start Interview
        },
        label: const Text('Interview Me'),
        icon: const Icon(Icons.mic),
      ),
    );
  }

  Widget _buildStreakCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const Icon(Icons.local_fire_department, color: Colors.orange, size: 32),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '5 Day Streak',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  'Keep the momentum going!',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRitualStep(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool isCompleted,
    VoidCallback? onTap,
    bool isActionable = false,
  }) {
    return Card(
      elevation: isActionable ? 4 : 1,
      color: isActionable ? Theme.of(context).colorScheme.primaryContainer : null,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
          color: isCompleted ? Colors.green : null,
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: isActionable ? const Icon(Icons.arrow_forward) : null,
        onTap: onTap,
      ),
    );
  }
}
