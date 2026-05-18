import 'package:fetch_daily/data/models/breed.dart';
import 'package:fetch_daily/data/models/pet.dart';
import 'package:fetch_daily/data/repositories/breed_repository.dart';
import 'package:fetch_daily/data/repositories/pet_repository.dart';
import 'package:fetch_daily/modules/today/today_controller.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final currentPet = Rx<Pet?>(null);
  Breed? _breed;

  @override
  void onInit() {
    super.onInit();
    currentPet.value = Get.find<PetRepository>().loadPet();
    _loadBreed();
  }

  Future<void> _loadBreed() async {
    final key = currentPet.value?.breedKey;
    if (key == null || key.startsWith('other_')) {
      currentPet.refresh();
      return;
    }
    final breeds = await Get.find<BreedRepository>().loadAll();
    _breed = breeds[key];
    currentPet.refresh();
  }

  List<String> get watchpoints => _breed?.watchpoints ?? [];

  String get petName => currentPet.value?.name ?? 'My Pet';

  String? get photoPath => currentPet.value?.photoPath;

  String get breedDisplay {
    final key = currentPet.value?.breedKey ?? '';
    if (key == 'other_dog') return 'Other dog';
    if (key == 'other_cat') return 'Other cat';
    return _breed?.name ?? 'Unknown breed';
  }

  String get ageDisplay {
    final years = currentPet.value?.ageYears ?? 0;
    return '$years year${years == 1 ? '' : 's'} old';
  }

  Future<void> updatePetName(String newName) async {
    final pet = currentPet.value;
    if (pet == null || newName.isEmpty) return;
    final updated = Pet(
      id: pet.id,
      name: newName,
      photoPath: pet.photoPath,
      species: pet.species,
      breedKey: pet.breedKey,
      ageYears: pet.ageYears,
      ageStage: pet.ageStage,
      routine: pet.routine,
    );
    await Get.find<PetRepository>().savePet(updated);
    currentPet.value = updated;
    if (Get.isRegistered<TodayController>()) {
      Get.find<TodayController>().refreshPet();
    }
  }
}
