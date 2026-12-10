import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart';
import 'package:flutter_secure_storage/test/test_flutter_secure_storage_platform.dart';
import 'package:campus_notify/data/token_store.dart';

void main() {
  late Map<String, String> data;
  late TokenStore tokenStore;

  setUp(() {
    data = {'other_app_data': 'keep-this-data'};

    FlutterSecureStoragePlatform.instance = TestFlutterSecureStoragePlatform(
      data,
    );

    tokenStore = TokenStore(storage: const FlutterSecureStorage());
  });

  group('TokenStore Security Test', () {
    test('save menyimpan access token dan refresh token', () async {
      await tokenStore.save(
        access: 'test-access-token',
        refresh: 'test-refresh-token',
      );

      expect(data['access_token'], 'test-access-token');
      expect(data['refresh_token'], 'test-refresh-token');
    });

    test('readAccess dan readRefresh membaca token', () async {
      await tokenStore.save(
        access: 'test-access-token',
        refresh: 'test-refresh-token',
      );

      expect(await tokenStore.readAccess(), 'test-access-token');
      expect(await tokenStore.readRefresh(), 'test-refresh-token');
    });

    test('clear hanya menghapus token milik TokenStore', () async {
      await tokenStore.save(
        access: 'test-access-token',
        refresh: 'test-refresh-token',
      );

      await tokenStore.clear();

      expect(await tokenStore.readAccess(), isNull);
      expect(await tokenStore.readRefresh(), isNull);

      // Data lain tidak boleh ikut terhapus.
      expect(data['other_app_data'], 'keep-this-data');
    });
  });
}
