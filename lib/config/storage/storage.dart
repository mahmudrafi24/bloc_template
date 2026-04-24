/*
 * @Author: Modacher Mahmud Rafi
 * @Date: 2026-04-25 02:21:22
 * @Email: work.rafi.mahmud@gmail.com
 */
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class Storage {
  Storage._();
  static final Storage instance = Storage._();

  bool isInitalized = false;

  static const String lastLocationKey = 'last_location';

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<String?> read(String key) async {
    return await _storage.read(key: key);
  }

  Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }
}
