import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class FetchHaptics {
  static void light() {
    if (!kIsWeb) HapticFeedback.lightImpact();
  }

  static void medium() {
    if (!kIsWeb) HapticFeedback.mediumImpact();
  }
}
