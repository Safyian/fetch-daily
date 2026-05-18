import 'package:get/get.dart';
import 'package:fetch_daily/modules/onboarding/onboarding_controller.dart';

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: Inject BreedRepository and PetRepository when implemented
    Get.lazyPut<OnboardingController>(() => OnboardingController());
  }
}
