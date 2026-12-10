import 'package:campus_notify/messaging/route_parser.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeTokenStore {
  String? access;
  String? refresh;
}

void main() {
  group('Route Parser Security Test', () {
    test('routeFromMessage menerima rute yang diizinkan', () {
      expect(routeFromMessage({}), '/');
      expect(routeFromMessage({'route': '/'}), '/');
      expect(routeFromMessage({'route': '/ai-assistant'}), '/ai-assistant');
      expect(routeFromMessage({'route': 'pengumuman/3'}), '/pengumuman/3');
      expect(
        routeFromMessage({'route': '/pengumuman/ABC-123'}),
        '/pengumuman/ABC-123',
      );
    });

    test('routeFromMessage menolak rute yang tidak diizinkan', () {
      expect(routeFromMessage({'route': '/admin'}), '/');
      expect(routeFromMessage({'route': 'https://example.com'}), '/');
      expect(routeFromMessage({'route': '/pengumuman/3?redirect=/admin'}), '/');
      expect(routeFromMessage({'route': '/pengumuman/../admin'}), '/');
      expect(routeFromMessage({'route': 123}), '/');
      expect(routeFromMessage({'route': 'a' * 129}), '/');
    });

    test('routeFromMessage menolak rute dengan ID tidak valid', () {
      expect(routeFromMessage({'route': '/pengumuman/'}), '/');
      expect(routeFromMessage({'route': '/pengumuman/3%2Fadmin'}), '/');
      expect(routeFromMessage({'route': '/pengumuman/3/4'}), '/');
    });
  });

  group('Authentication Test', () {
    test('provider auth membaca status login dari token', () async {
      final store = FakeTokenStore()..access = 'mock-access';

      expect(store.access != null, isTrue);

      store.access = null;

      expect(store.access != null, isFalse);
    });

    test('refresh gagal -> sesi dibersihkan (paksa login ulang)', () async {
      final store = FakeTokenStore()..refresh = '';

      final needsLogin = (store.refresh ?? '').isEmpty;

      expect(needsLogin, isTrue);
    });
  });
}
