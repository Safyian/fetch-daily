import 'package:flutter/material.dart';
import 'package:fetch_daily/core/utils/time_block.dart';

enum RoutineCategory { feed, walk, play, grooming, meds, rest }

class RoutineItem {
  final String id;
  final String title;
  final String icon;
  final RoutineCategory category;
  final TimeBlock timeBlock;
  final TimeOfDay suggestedTime;
  final int durationMinutes;
  final String? note;

  const RoutineItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.category,
    required this.timeBlock,
    required this.suggestedTime,
    required this.durationMinutes,
    this.note,
  });

  factory RoutineItem.fromJson(Map<String, dynamic> json) {
    final parts = (json['suggestedTime'] as String).split(':');
    return RoutineItem(
      id: json['id'] as String,
      title: json['title'] as String,
      icon: json['icon'] as String,
      category: RoutineCategory.values.byName(json['category'] as String),
      timeBlock: TimeBlock.values.byName(json['timeBlock'] as String),
      suggestedTime: TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      ),
      durationMinutes: json['durationMinutes'] as int,
      note: json['note'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'icon': icon,
        'category': category.name,
        'timeBlock': timeBlock.name,
        'suggestedTime':
            '${suggestedTime.hour.toString().padLeft(2, '0')}:${suggestedTime.minute.toString().padLeft(2, '0')}',
        'durationMinutes': durationMinutes,
        'note': note,
      };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RoutineItem && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
