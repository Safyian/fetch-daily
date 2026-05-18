import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:fetch_daily/data/models/breed.dart';

class BreedRepository {
  static Map<String, Breed>? _cache;

  Future<Map<String, Breed>> loadAll() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/data/breeds.json');
    final map = jsonDecode(raw) as Map<String, dynamic>;
    _cache = map.map(
      (key, value) => MapEntry(key, Breed.fromJson(key, value as Map<String, dynamic>)),
    );
    return _cache!;
  }
}
