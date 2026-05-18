import 'package:get/get.dart';
import 'package:fetch_daily/modules/routine_detail/routine_detail_controller.dart';

class RoutineDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoutineDetailController>(() => RoutineDetailController());
  }
}
