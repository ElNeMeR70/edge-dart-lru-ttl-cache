import 'package:test/test.dart';
import 'package:edge_dart_lru_ttl_cache/edge_dart_lru_ttl_cache.dart';

void main() {
  test('edge-dart-lru-ttl-cache core behavior', () {
    final c = LruCache<String, int>(2)..put('a', 1)..put('b', 2)..put('c', 3);
    expect(c.get('a'), isNull);
    expect(c.get('c'), equals(3));
  });
}
