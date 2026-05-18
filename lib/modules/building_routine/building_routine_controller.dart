import 'dart:async';

import 'package:fetch_daily/routes/app_routes.dart';
import 'package:get/get.dart';

class BuildingRoutineController extends GetxController {
  late final String breedTagline;
  final _messageIndex = 0.obs;

  static const _messages = [
    "Checking your breed's needs...",
    'Factoring in age and activity...',
    'Building your morning routine...',
    'Adding afternoon activities...',
    'Putting the finishing touches... 🐾',
  ];

  Timer? _messageTimer;
  Timer? _navTimer;

  @override
  void onInit() {
    super.onInit();
    breedTagline = (Get.arguments as String?) ?? 'Building your routine...';

    _messageTimer = Timer.periodic(const Duration(milliseconds: 800), (_) {
      if (_messageIndex.value < _messages.length - 1) {
        _messageIndex.value++;
      }
    });

    _navTimer = Timer(const Duration(milliseconds: 3200), () {
      Get.offAllNamed(AppRoutes.today);
    });
  }

  @override
  void onClose() {
    _messageTimer?.cancel();
    _navTimer?.cancel();
    super.onClose();
  }

  String get currentMessage => _messages[_messageIndex.value];
}
