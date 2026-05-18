import 'package:get/get.dart';
import 'package:fetch_daily/data/models/pet.dart';
import 'package:fetch_daily/data/repositories/breed_repository.dart';
import 'package:fetch_daily/data/repositories/pet_repository.dart';
import 'package:fetch_daily/routes/app_routes.dart';

class OnboardingController extends GetxController {
  final currentStep = 0.obs;
  final petType = ''.obs;
  final breedKey = ''.obs;
  final ageYears = 1.obs;
  final activityLevel = ''.obs;
  final conditions = <String>[].obs;

  bool _canGoBack = false;
  bool get canGoBack => _canGoBack;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    _canGoBack = (args is Map && args['canGoBack'] == true);
    ever(petType, (_) => breedKey.value = '');
  }

  void nextStep() {
    if (currentStep.value < 4) currentStep.value++;
  }

  void prevStep() {
    if (currentStep.value > 0) currentStep.value--;
  }

  bool get canAdvance {
    switch (currentStep.value) {
      case 0:
        return petType.value.isNotEmpty;
      case 1:
        return breedKey.value.isNotEmpty;
      case 2:
        return true;
      case 3:
        return activityLevel.value.isNotEmpty;
      case 4:
        return true;
      default:
        return false;
    }
  }

  Future<void> finish() async {
    final breeds = await Get.find<BreedRepository>().loadAll();
    String key = breedKey.value;
    if (key.startsWith('other_')) {
      key = petType.value == 'dog' ? 'cavoodle' : 'domestic_shorthair';
    }
    final breed = breeds[key];
    if (breed == null) return;

    final pet = Pet(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: 'My ${breed.name}',
      photoPath: 'assets/images/pets/$key.webp',
      species: petType.value,
      breedKey: breedKey.value,
      ageYears: ageYears.value,
      ageStage: _ageStage(ageYears.value, petType.value),
      routine: List.from(breed.defaultRoutine),
    );

    await Get.find<PetRepository>().savePet(pet);
    Get.offAllNamed(
      AppRoutes.buildingRoutine,
      arguments: breed.tagline,
    );
  }

  AgeStage _ageStage(int years, String species) {
    if (species == 'cat') {
      if (years <= 1) return AgeStage.puppy;
      if (years <= 10) return AgeStage.adult;
      return AgeStage.senior;
    }
    if (years <= 1) return AgeStage.puppy;
    if (years <= 7) return AgeStage.adult;
    return AgeStage.senior;
  }
}
