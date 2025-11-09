import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static final _storage = FlutterSecureStorage();
  static const _keyKey = 'aes_key';
  static const _ivKey = 'aes_iv';


  static Future<String> getOrCreateKey() async {
    String? key = await _storage.read(key: _keyKey);
    if (key == null) {
      final generatedKey = _generateRandomString(32);
      await _storage.write(key: _keyKey, value: generatedKey);
      return generatedKey;
    }
    return key;
  }

  static Future<String> getOrCreateIV() async {
    String? iv = await _storage.read(key: _ivKey);
    if (iv == null) {
      final generatedIV = _generateRandomString(16);
      await _storage.write(key: _ivKey, value: generatedIV);
      return generatedIV;
    }
    return iv;
  }

  static String _generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    return List.generate(length, (index) => chars[(chars.length * (DateTime.now().millisecondsSinceEpoch + index) % chars.length) ~/ chars.length]).join();
  }
}
