import 'package:fetch_daily/modules/building_routine/building_routine_binding.dart';
import 'package:fetch_daily/modules/building_routine/building_routine_view.dart';
import 'package:fetch_daily/modules/onboarding/onboarding_binding.dart';
import 'package:fetch_daily/modules/onboarding/views/onboarding_view.dart';
import 'package:fetch_daily/modules/profile/profile_binding.dart';
import 'package:fetch_daily/modules/profile/profile_view.dart';
import 'package:fetch_daily/modules/routine_detail/routine_detail_binding.dart';
import 'package:fetch_daily/modules/routine_detail/routine_detail_view.dart';
import 'package:fetch_daily/modules/today/today_binding.dart';
import 'package:fetch_daily/modules/today/today_view.dart';
import 'package:flutter/animation.dart';
import 'package:get/get.dart';

import 'app_routes.dart';

abstract class AppPages {
  static const String initial = AppRoutes.today;

  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.buildingRoutine,
      page: () => const BuildingRoutineView(),
      binding: BuildingRoutineBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: AppRoutes.today,
      page: () => const TodayView(),
      binding: TodayBinding(),
    ),
    GetPage(
      name: AppRoutes.routineDetail,
      page: () => const RoutineDetailView(),
      binding: RoutineDetailBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 300),
    ),
  ];
}
