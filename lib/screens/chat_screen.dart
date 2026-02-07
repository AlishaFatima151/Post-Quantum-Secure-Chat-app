// FILE: lib/screens/chat_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/message_bubble.dart';
import '../services/encryption_service.dart';

class ChatScreen extends StatefulWidget {
  final String contactName;
  const ChatScreen({super.key, required this.contactName});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _ctl = TextEditingController();
  final List<Map<String, dynamic>> _msgs = [];
  bool _showBadge = false;
  Timer? _badgeTimer;

  void _send() {
    final text = _ctl.text.trim();
    if (text.isEmpty) return;
    final enc = EncryptionService.encrypt(text);
    setState(() {
      _msgs.add({'user': 'Me', 'text': enc, 'time': DateTime.now()});
      _showBadge = true;
    });
    _ctl.clear();
    _badgeTimer?.cancel();
    _badgeTimer = Timer(const Duration(seconds: 2), () => setState(() => _showBadge = false));
  }

  @override
  void dispose() {
    _ctl.dispose();
    _badgeTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        backgroundColor: AppTheme.cardDark,
        title: Text(widget.contactName), // <<--- show contact name
        actions: [
          IconButton(icon: Icon(Icons.shield, color: AppTheme.primary), onPressed: () {}),
          IconButton(icon: Icon(Icons.call, color: AppTheme.primary), onPressed: () {}),
          IconButton(icon: Icon(Icons.videocam, color: AppTheme.primary), onPressed: () {}),
        ],
      ),
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _msgs.length,
              itemBuilder: (context, i) {
                final m = _msgs[i];
                final isMe = m['user'] == 'Me';
                final plain = EncryptionService.decrypt(m['text'] as String);
                return MessageBubble(text: plain, isMe: isMe, time: m['time'] as DateTime);
              },
            ),
          ),

          // Quantum secure badge (appears briefly after send)
          AnimatedOpacity(
            opacity: _showBadge ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 220),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 18),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.accent,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.12), blurRadius: 12)],
                ),
                child: const Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.shield, color: Colors.white, size: 18),
                  SizedBox(width: 10),
                  Text('Your message is Quantum Secure ✓', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                ]),
              ),
            ),
          ),

          // input
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(color: AppTheme.cardDark, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 10)]),
            child: Row(children: [
              IconButton(icon: Icon(Icons.attach_file, color: AppTheme.primary), onPressed: () {}),
              Expanded(child: TextField(controller: _ctl, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(hintText: 'Type a message...', hintStyle: TextStyle(color: Colors.white70), border: InputBorder.none))),
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(colors: [AppTheme.accent, AppTheme.primary]),
                  boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.12), blurRadius: 10)],
                ),
                child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: _send),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}
