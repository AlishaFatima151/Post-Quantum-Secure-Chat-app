// FILE: lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';
import 'contacts_screen.dart';
import 'chat_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 1; // default to Chats

  final List<Widget> _pages = const [
    ContactsScreen(),
    // placeholder for Chats list - you can replace with actual chats list screen
    Center(child: Text('Chats will appear here', style: TextStyle(color: Colors.white))),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(child: _pages[_index]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        backgroundColor: AppTheme.cardDark,
        selectedItemColor: AppTheme.neon,
        unselectedItemColor: AppTheme.textDim,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Contacts'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.primary,
        child: const Icon(Icons.person_search, color: Colors.black),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactsScreen())),
      ),
    );
  }
}
