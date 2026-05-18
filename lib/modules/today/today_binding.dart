import 'package:get/get.dart';
import 'package:fetch_daily/modules/today/today_controller.dart';

class TodayBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: Inject PetRepository and BreedRepository into TodayController
    Get.lazyPut<TodayController>(() => TodayController());
  }
}
