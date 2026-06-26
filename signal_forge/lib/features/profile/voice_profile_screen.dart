import 'package:flutter/material.dart';

class VoiceProfileScreen extends StatelessWidget {
  const VoiceProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Voice Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          ListTile(title: Text('Pillars'), subtitle: Text('Contrarian, Build-in-Public...')),
          ListTile(title: Text('Tone Rules'), subtitle: Text('Short sentences, Strong POV...')),
          ListTile(title: Text('Posting Schedule'), subtitle: Text('9:00 AM EST')),
        ],
      ),
    );
  }
}
