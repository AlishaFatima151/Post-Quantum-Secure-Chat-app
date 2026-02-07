// FILE: lib/screens/contacts_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';
import 'chat_screen.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final contacts = [
      {'name': 'Alice', 'status': 'Online'},
      {'name': 'Bob', 'status': 'Offline'},
      {'name': 'Eve', 'status': 'Away'},
    ];

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(title: const Text('Contacts'), backgroundColor: AppTheme.cardDark),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: contacts.length,
        itemBuilder: (context, i) {
          final c = contacts[i];
          return Card(
            color: AppTheme.chatBubble,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: AppTheme.primary, child: Text(c['name']![0], style: const TextStyle(color: Colors.white))),
              title: Text(c['name']!, style: const TextStyle(color: Colors.white)),
              subtitle: Text(c['status']!, style: const TextStyle(color: Colors.white70)),
              // removed trailing icon; open chat on tap (like WhatsApp)
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(contactName: c['name']!)));
              },
            ),
          );
        },
      ),
    );
  }
}
