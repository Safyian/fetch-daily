import 'package:fetch_daily/data/models/routine_item.dart';

class Breed {
  final String key;
  final String name;
  final String species;
  final String tagline;
  final List<String> watchpoints;
  final List<RoutineItem> defaultRoutine;

  const Breed({
    required this.key,
    required this.name,
    required this.species,
    required this.tagline,
    required this.watchpoints,
    required this.defaultRoutine,
  });

  factory Breed.fromJson(String key, Map<String, dynamic> json) => Breed(
    key: key,
    name: json['name'] as String,
    species: json['species'] as String,
    tagline:
        json['tagline'] as String? ??
        'Your ${json['name']} loves their routine',
    watchpoints: List<String>.from(json['watchpoints'] as List),
    defaultRoutine: (json['defaultRoutine'] as List)
        .map((e) => RoutineItem.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Breed && runtimeType == other.runtimeType && key == other.key;

  @override
  int get hashCode => key.hashCode;
}
