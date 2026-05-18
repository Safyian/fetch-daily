import 'package:get/get.dart';
import 'package:fetch_daily/data/models/routine_item.dart';

class RoutineDetailController extends GetxController {
  late final RoutineItem item;

  @override
  void onInit() {
    super.onInit();
    item = Get.arguments as RoutineItem;
  }
}
