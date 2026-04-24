/*
 * @Author: Modacher Mahmud Rafi
 * @Date: 2026-04-25 02:21:22
 * @Email: work.rafi.mahmud@gmail.com
 */
import 'package:mygarage/config/storage/storage.dart';

class StorageService {
  StorageService._();
  static final StorageService instance = StorageService._();

  Future<String?> get accessToken => Storage.instance.read('access_token');
  set accessToken(String value) => Storage.instance.write('access_token', value);

  Future<String?> get refreshToken => Storage.instance.read('refresh_token');
  set refreshToken(String value) => Storage.instance.write('refresh_token', value);

  Future<void> clearDb() async {
    await Storage.instance.deleteAll();
  }
}
