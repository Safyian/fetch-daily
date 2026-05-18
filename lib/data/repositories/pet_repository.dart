import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:fetch_daily/data/models/pet.dart';

class PetRepository {
  static const _petKey = 'current_pet';

  final Box<String> _box;

  PetRepository(this._box);

  Future<void> savePet(Pet pet) async {
    await _box.put(_petKey, jsonEncode(pet.toJson()));
  }

  Pet? loadPet() {
    final raw = _box.get(_petKey);
    if (raw == null) return null;
    return Pet.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> clearPet() async {
    await _box.delete(_petKey);
  }

  bool get hasPet => _box.containsKey(_petKey);
}
