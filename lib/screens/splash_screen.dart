// FILE: lib/screens/splash_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import '../theme.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _scaleController;
  late final Animation<double> _scaleAnim;

  late final AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();

    // scale animation: single slow zoom-in (3s)
    _scaleController = AnimationController(vsync: this, duration: const Duration(seconds: 3));
    _scaleAnim = Tween<double>(begin: 0.92, end: 1.06).animate(CurvedAnimation(parent: _scaleController, curve: Curves.easeOutCubic));
    _scaleController.forward();

    // shimmer controller for shiny text
    _shimmerController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat();

    // navigate after 7 seconds total (3s animation + 4s hold)
    Timer(const Duration(seconds: 7), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const OnboardingScreen()));
    });
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  // simple shader-based shimmer over the title text
  Widget _shinyTitle() {
    return AnimatedBuilder(
      animation: _shimmerController,
      builder: (context, child) {
        final shimmerPos = (_shimmerController.value * 2) - 0.5; // -0.5 .. 1.5
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              colors: [AppTheme.primary.withOpacity(0.2), AppTheme.neon.withOpacity(0.95), AppTheme.accent.withOpacity(0.95), AppTheme.primary.withOpacity(0.15)],
              stops: [0.0, 0.45, 0.55, 1.0],
              begin: Alignment(-1.0 + shimmerPos, 0),
              end: Alignment(1.0 + shimmerPos, 0),
            ).createShader(bounds);
          },
          child: Text(
            'QuantumCore',
            style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w900, letterSpacing: 1.2),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: Center(
        child: ScaleTransition(
          scale: _scaleAnim,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 210,
                height: 210,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: AppTheme.primary.withOpacity(0.35), blurRadius: 40, spreadRadius: 6),
                    BoxShadow(color: AppTheme.accent.withOpacity(0.18), blurRadius: 30, spreadRadius: 2),
                  ],
                ),
                child: ClipOval(child: Image.asset('assets/logo.png', fit: BoxFit.cover)),
              ),
              const SizedBox(height: 26),

              // shiny, larger title
              _shinyTitle(),

              const SizedBox(height: 10),
              Text('Post-Quantum Secure Messaging for the Future', style: TextStyle(color: AppTheme.textDim)),
            ],
          ),
        ),
      ),
    );
  }
}
