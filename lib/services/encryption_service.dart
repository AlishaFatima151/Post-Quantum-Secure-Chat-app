import 'dart:convert';
import 'dart:typed_data';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';

class EncryptionService {
  // singleton
  static final EncryptionService _instance = EncryptionService._internal();
  factory EncryptionService() => _instance;
  EncryptionService._internal();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // simple local register/login (demo only)
  Future<bool> register(String username, String password) async {
    await init();
    final key = 'user_$username';
    if (_prefs!.containsKey(key)) return false;
    final salt = DateTime.now().millisecondsSinceEpoch.toString();
    final hashed = base64Encode(utf8.encode('$password:$salt'));
    await _prefs!.setString(key, jsonEncode({'salt': salt, 'hash': hashed}));
    return true;
  }

  Future<bool> login(String username, String password) async {
    await init();
    final key = 'user_$username';
    if (!_prefs!.containsKey(key)) return false;
    final raw = _prefs!.getString(key)!;
    final obj = jsonDecode(raw);
    final salt = obj['salt'] as String;
    final stored = obj['hash'] as String;
    final check = base64Encode(utf8.encode('$password:$salt'));
    return stored == check;
  }

  // local AES key placeholder
  Future<void> generateAESKey() async {
    await init();
    final k = base64Encode(_randomBytes(32));
    await _prefs!.setString('aes_key', k);
  }

  Future<Uint8List?> loadAESKey() async {
    await init();
    final s = _prefs!.getString('aes_key');
    if (s == null) return null;
    return base64Decode(s);
  }

  Future<void> saveAESKey(Uint8List key) async {
    await init();
    await _prefs!.setString('aes_key', base64Encode(key));
  }

  // demo encrypt/decrypt to show "encrypted" messages in UI
  static String encrypt(String plain) {
    // simple marker + base64 — placeholder only
    return '🔐${base64Encode(utf8.encode(plain))}';
  }

  static String decrypt(String cipher) {
    if (!cipher.startsWith('🔐')) return cipher;
    try {
      final b = base64Decode(cipher.substring(1));
      return utf8.decode(b);
    } catch (_) {
      return cipher;
    }
  }

  Uint8List _randomBytes(int n) {
    final rnd = Random.secure();
    final out = Uint8List(n);
    for (var i = 0; i < n; i++) out[i] = rnd.nextInt(256);
    return out;
  }
}
