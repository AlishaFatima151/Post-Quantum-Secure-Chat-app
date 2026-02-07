import 'package:flutter/material.dart';
import '../theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(title: const Text('About QuantumCore'), backgroundColor: AppTheme.cardDark),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: AppTheme.chatBubble, borderRadius: BorderRadius.circular(16)),
            child: Column(children: [
              ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset('assets/logo.png', width: 140, height: 140, fit: BoxFit.cover)),
              const SizedBox(height: 16),
              const Text('QuantumCore', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text('Post-Quantum Secure Messaging', style: TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 18),
          Card(color: AppTheme.chatBubble, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
            Text('About', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('QuantumCore is designed to be future-proof and privacy-first. This demo app shows UI and local encryption placeholders.'),
            SizedBox(height: 8),
            Text('Features:'),
            Text('- End-to-end encryption (local AES placeholder)'),
            Text('- Encrypted media & files (placeholders)'),
            Text('- Voice notes & video-call UI placeholders'),
            Text('- Biometric & 2FA scaffolding'),
          ]))),
        ]),
      ),
    );
  }
}
