import 'package:get/get.dart';
import 'package:fetch_daily/modules/building_routine/building_routine_controller.dart';

class BuildingRoutineBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BuildingRoutineController>(
        () => BuildingRoutineController());
  }
}
