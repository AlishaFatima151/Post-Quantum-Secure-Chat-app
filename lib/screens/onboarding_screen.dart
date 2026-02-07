import 'package:flutter/material.dart';
import '../theme.dart';
import 'auth_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(26),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/logo.png', width: 140, height: 140),
              const SizedBox(height: 28),
              Text('QuantumCore', style: TextStyle(color: AppTheme.primary, fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text('Post-Quantum Secure Messaging for the Future', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.textDim)),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.black, padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 14)),
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AuthScreen())),
                child: const Text('Get Started', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
