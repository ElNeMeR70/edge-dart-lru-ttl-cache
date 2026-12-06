library edge_dart_lru_ttl_cache;

import 'dart:collection';
class LruCache<K, V> {
  final int capacity;
  final _map = LinkedHashMap<K, V>();
  LruCache(this.capacity);
  V? get(K key) { if (!_map.containsKey(key)) return null; final v = _map.remove(key) as V; _map[key] = v; return v; }
  void put(K key, V value) { _map.remove(key); _map[key] = value; if (_map.length > capacity) _map.remove(_map.keys.first); }
}
