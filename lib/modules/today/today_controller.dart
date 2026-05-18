import 'package:fetch_daily/core/utils/time_block.dart';
import 'package:fetch_daily/data/models/pet.dart';
import 'package:fetch_daily/data/models/routine_item.dart';
import 'package:fetch_daily/data/repositories/breed_repository.dart';
import 'package:fetch_daily/data/repositories/pet_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TodayController extends GetxController {
  final currentPet = Rx<Pet?>(null);
  final _routineItems = <RoutineItem>[].obs;
  final completedToday = <String>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadPet();
  }

  Future<void> _loadPet() async {
    final pet = Get.find<PetRepository>().loadPet();
    if (pet != null) {
      currentPet.value = pet;
      _routineItems.assignAll(pet.routine);
    } else {
      final breeds = await Get.find<BreedRepository>().loadAll();
      final cavoodle = breeds['cavoodle'];
      if (cavoodle != null) _routineItems.assignAll(cavoodle.defaultRoutine);
    }
    isLoading.value = false;
  }

  void refreshPet() {
    final loaded = Get.find<PetRepository>().loadPet();
    if (loaded != null) {
      currentPet.value = loaded;
    }
  }

  static String _fmtTime(TimeOfDay t) {
    final h = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m${t.period == DayPeriod.am ? 'am' : 'pm'}';
  }

  String? get nextMorningLabel {
    final morning = itemsFor(TimeBlock.morning);
    if (morning.isEmpty) return null;
    final first = morning.first;
    return 'Next up: ${first.title} at ${_fmtTime(first.suggestedTime)}';
  }

  void toggleComplete(String id) {
    if (completedToday.contains(id)) {
      completedToday.remove(id);
    } else {
      completedToday.add(id);
    }
  }

  String get petName => currentPet.value?.name ?? 'Charlie';
  String? get petPhotoPath => currentPet.value?.photoPath;
  List<RoutineItem> get routine => _routineItems;

  RoutineItem? get nowItem {
    if (_routineItems.isEmpty) return null;
    final now = TimeOfDay.now();
    final nowMins = now.hour * 60 + now.minute;

    RoutineItem? best;
    int bestDiff = 999999;
    for (final item in _routineItems) {
      final itemMins = item.suggestedTime.hour * 60 + item.suggestedTime.minute;
      final diff = itemMins - nowMins;
      if (diff >= 0 && diff < bestDiff) {
        bestDiff = diff;
        best = item;
      }
    }
    if (best != null) return best;

    // All past — return most recently past
    bestDiff = 999999;
    for (final item in _routineItems) {
      final itemMins = item.suggestedTime.hour * 60 + item.suggestedTime.minute;
      final diff = nowMins - itemMins;
      if (diff < bestDiff) {
        bestDiff = diff;
        best = item;
      }
    }
    return best;
  }

  List<RoutineItem> itemsFor(TimeBlock block) =>
      _routineItems.where((i) => i.timeBlock == block).toList();

  int get streakDays => 3;
}
