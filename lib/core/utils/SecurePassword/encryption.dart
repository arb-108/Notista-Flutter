

import 'package:encrypt/encrypt.dart';
import 'package:notista/core/utils/SecurePassword/secureStorage.dart';

class EncryptionHelper {
  static Future<Encrypter> _getEncrypter() async {
    final keyStr = await SecureStorage.getOrCreateKey();
    final key = Key.fromUtf8(keyStr);
    return Encrypter(AES(key, mode: AESMode.cbc));
  }

  static Future<String> encryptPassword(String password) async {
    final encrypter = await _getEncrypter();
    final ivStr = await SecureStorage.getOrCreateIV();
    return encrypter.encrypt(password, iv: IV.fromUtf8(ivStr)).base64;
  }

  static Future<String> decryptPassword(String encryptedPassword) async {
    final encrypter = await _getEncrypter();
    final ivStr = await SecureStorage.getOrCreateIV();
    return encrypter.decrypt64(encryptedPassword, iv: IV.fromUtf8(ivStr));
  }
}
