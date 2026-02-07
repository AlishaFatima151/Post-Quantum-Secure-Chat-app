// FILE: lib/screens/auth_screen.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';
import '../services/encryption_service.dart';
import 'home_screen.dart';

enum AuthMethod { username, email, phone }

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  AuthMethod _method = AuthMethod.email;
  final _userC = TextEditingController();
  final _emailC = TextEditingController();
  final _phoneC = TextEditingController();
  final _passC = TextEditingController();
  final _otpC = TextEditingController();
  bool _loading = false;
  String _status = '';

  Future<void> _sendOtpDemo(String phone) async {
    // Demo: generate OTP and store in prefs (DO NOT use for production)
    final prefs = await SharedPreferences.getInstance();
    final code = (100000 + (DateTime.now().millisecondsSinceEpoch % 899999)).toString();
    await prefs.setString('otp_$phone', code);
    // For demo only: show the OTP in a dialog so user can test
    showDialog(context: context, builder: (_) {
      return AlertDialog(
        title: const Text('Demo OTP Sent'),
        content: Text('OTP (demo): $code\n\nIn production this would be sent by SMS.'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      );
    });
  }

  Future<bool> _verifyOtp(String phone, String code) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString('otp_$phone');
    return stored == code;
  }

  Future<void> _submitEmailOrUser({required bool register}) async {
    final name = _method == AuthMethod.username ? _userC.text.trim() : _emailC.text.trim();
    final pass = _passC.text.trim();
    if (name.isEmpty || pass.length < 6) {
      setState(() => _status = 'Enter valid credentials');
      return;
    }
    setState(() => _loading = true);
    await EncryptionService().init();
    bool ok;
    if (register) {
      ok = await EncryptionService().register(name, pass);
    } else {
      ok = await EncryptionService().login(name, pass);
    }
    setState(() => _loading = false);
    if (!ok) {
      setState(() => _status = 'Auth failed (already exists or wrong password)');
      return;
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
  }

  Future<void> _submitPhoneOtp() async {
    final phone = _phoneC.text.trim();
    final code = _otpC.text.trim();
    if (phone.isEmpty) {
      setState(() => _status = 'Enter phone number');
      return;
    }
    setState(() => _loading = true);
    if (code.isEmpty) {
      // send OTP
      await _sendOtpDemo(phone);
      setState(() => _loading = false);
      setState(() => _status = 'OTP sent (demo)');
      return;
    } else {
      final ok = await _verifyOtp(phone, code);
      setState(() => _loading = false);
      if (!ok) {
        setState(() => _status = 'Invalid OTP');
        return;
      }
      // on success, create a demo local account tied to phone (if not exists)
      await EncryptionService().init();
      final regOk = await EncryptionService().register('phone_$phone', 'otp_auth'); // placeholder
      // continue to home
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
    }
  }

  @override
  void dispose() {
    _userC.dispose();
    _emailC.dispose();
    _phoneC.dispose();
    _passC.dispose();
    _otpC.dispose();
    super.dispose();
  }

  Widget _methodSelector() {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      ChoiceChip(label: const Text('Email/Gmail'), selected: _method == AuthMethod.email, onSelected: (_) => setState(() => _method = AuthMethod.email)),
      const SizedBox(width: 8),
      ChoiceChip(label: const Text('Username'), selected: _method == AuthMethod.username, onSelected: (_) => setState(() => _method = AuthMethod.username)),
      const SizedBox(width: 8),
      ChoiceChip(label: const Text('Phone (OTP)'), selected: _method == AuthMethod.phone, onSelected: (_) => setState(() => _method = AuthMethod.phone)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Card(
            color: AppTheme.cardDark,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            elevation: 14,
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('QuantumCore', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                _methodSelector(),
                const SizedBox(height: 16),

                if (_method == AuthMethod.username) ...[
                  TextField(controller: _userC, decoration: const InputDecoration(labelText: 'Username', prefixIcon: Icon(Icons.person)), style: const TextStyle(color: Colors.white)),
                  const SizedBox(height: 10),
                  TextField(controller: _passC, obscureText: true, decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock)), style: const TextStyle(color: Colors.white)),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(child: ElevatedButton(onPressed: _loading ? null : () => _submitEmailOrUser(register: false), style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.black), child: const Text('Login'))),
                    const SizedBox(width: 10),
                    Expanded(child: ElevatedButton(onPressed: _loading ? null : () => _submitEmailOrUser(register: true), style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accent, foregroundColor: Colors.white), child: const Text('Register'))),
                  ]),
                ] else if (_method == AuthMethod.email) ...[
                  TextField(controller: _emailC, decoration: const InputDecoration(labelText: 'Gmail address', prefixIcon: Icon(Icons.email)), style: const TextStyle(color: Colors.white)),
                  const SizedBox(height: 10),
                  TextField(controller: _passC, obscureText: true, decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock)), style: const TextStyle(color: Colors.white)),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(child: ElevatedButton(onPressed: _loading ? null : () => _submitEmailOrUser(register: false), style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.black), child: const Text('Login'))),
                    const SizedBox(width: 10),
                    Expanded(child: ElevatedButton(onPressed: _loading ? null : () => _submitEmailOrUser(register: true), style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accent, foregroundColor: Colors.white), child: const Text('Register'))),
                  ]),
                  const SizedBox(height: 10),
                  // Placeholder for real Google sign in
                  OutlinedButton.icon(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Google Sign-In not configured (demo).'))); }, icon: const Icon(Icons.login), label: const Text('Sign in with Google')),
                ] else ...[
                  TextField(controller: _phoneC, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Phone number (with country code)', prefixIcon: Icon(Icons.phone)), style: const TextStyle(color: Colors.white)),
                  const SizedBox(height: 10),
                  TextField(controller: _otpC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'OTP (enter after sending)', prefixIcon: Icon(Icons.verified)), style: const TextStyle(color: Colors.white)),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(child: ElevatedButton(onPressed: _loading ? null : () => _submitPhoneOtp(), style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.black), child: const Text('Send OTP / Verify'))),
                  ]),
                ],

                const SizedBox(height: 10),
                if (_status.isNotEmpty) Text(_status, style: const TextStyle(color: Colors.amber)),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
