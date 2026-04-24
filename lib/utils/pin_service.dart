import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class PinService {
  static const _storage = FlutterSecureStorage();
  static const _key = 'user_pin';

  static Future<void> setPin(String pin) async {
    await _storage.write(key: _key, value: pin);
  }

  static Future<String?> getPin() async {
    return await _storage.read(key: _key);
  }
}