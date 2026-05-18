import 'package:fetch_daily/data/models/routine_item.dart';

enum AgeStage { puppy, adult, senior }

class Pet {
  final String id;
  final String name;
  final String? photoPath;
  final String species;
  final String breedKey;
  final int ageYears;
  final AgeStage ageStage;
  final List<RoutineItem> routine;

  const Pet({
    required this.id,
    required this.name,
    this.photoPath,
    required this.species,
    required this.breedKey,
    required this.ageYears,
    required this.ageStage,
    required this.routine,
  });

  factory Pet.fromJson(Map<String, dynamic> json) => Pet(
        id: json['id'] as String,
        name: json['name'] as String,
        photoPath: json['photoPath'] as String?,
        species: json['species'] as String,
        breedKey: json['breedKey'] as String,
        ageYears: json['ageYears'] as int,
        ageStage: AgeStage.values.byName(json['ageStage'] as String),
        routine: (json['routine'] as List)
            .map((e) => RoutineItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'photoPath': photoPath,
        'species': species,
        'breedKey': breedKey,
        'ageYears': ageYears,
        'ageStage': ageStage.name,
        'routine': routine.map((e) => e.toJson()).toList(),
      };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Pet &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          photoPath == other.photoPath &&
          species == other.species &&
          breedKey == other.breedKey &&
          ageYears == other.ageYears &&
          ageStage == other.ageStage;

  @override
  int get hashCode =>
      Object.hash(id, name, photoPath, species, breedKey, ageYears, ageStage);
}
