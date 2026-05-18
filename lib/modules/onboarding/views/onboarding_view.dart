import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/radii.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/haptics.dart';
import 'package:fetch_daily/modules/onboarding/onboarding_controller.dart';
import 'package:fetch_daily/modules/onboarding/steps/step_activity.dart';
import 'package:fetch_daily/modules/onboarding/steps/step_age.dart';
import 'package:fetch_daily/modules/onboarding/steps/step_breed.dart';
import 'package:fetch_daily/modules/onboarding/steps/step_conditions.dart';
import 'package:fetch_daily/modules/onboarding/steps/step_pet_type.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: FetchColors.cream,
      body: SafeArea(
        child: Obx(() {
          final step = controller.currentStep.value;
          final canAdvance = controller.canAdvance;
          return Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Space.md,
                  vertical: Space.md,
                ),
                child: Row(
                  children: [
                    Visibility(
                      visible: step > 0 || controller.canGoBack,
                      maintainSize: true,
                      maintainAnimation: true,
                      maintainState: true,
                      child: GestureDetector(
                        onTap: () {
                          if (step == 0) {
                            if (controller.canGoBack) Get.back();
                          } else {
                            controller.prevStep();
                          }
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: FetchColors.surface,
                            border: Border.all(
                              color: FetchColors.inkFaint,
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 18,
                            color: FetchColors.ink,
                          ),
                        ),
                      ),
                    ),
                    // Progress dots
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (i) {
                          final active = i == step;
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                              width: active ? 24 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: active
                                    ? FetchColors.pinkDeep
                                    : FetchColors.inkFaint,
                                borderRadius: BorderRadius.circular(Radii.pill),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    // Skip / placeholder
                    if (step == 4)
                      TextButton(
                        onPressed: controller.finish,
                        child: Text(
                          'Skip',
                          style: tt.bodyMedium?.copyWith(
                            color: FetchColors.inkSoft,
                          ),
                        ),
                      )
                    else
                      const SizedBox(width: 40),
                  ],
                ),
              ),

              // Step content
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeIn,
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.04, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: KeyedSubtree(
                    key: ValueKey(step),
                    child: const [
                      StepPetType(),
                      StepBreed(),
                      StepAge(),
                      StepActivity(),
                      StepConditions(),
                    ][step],
                  ),
                ),
              ),

              // Bottom button
              Padding(
                padding: const EdgeInsets.all(Space.md),
                child: GestureDetector(
                  onTap: canAdvance
                      ? () {
                          FetchHaptics.medium();
                          if (step < 4) {
                            controller.nextStep();
                          } else {
                            controller.finish();
                          }
                        }
                      : null,
                  child: Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      color: canAdvance
                          ? FetchColors.pinkDeep
                          : FetchColors.pinkSubtle,
                      borderRadius: BorderRadius.circular(Radii.pill),
                    ),
                    child: Center(
                      child: Text(
                        step < 4 ? 'Continue' : 'Build my routine',
                        style: tt.titleLarge?.copyWith(
                          color: canAdvance
                              ? Colors.white
                              : FetchColors.inkFaint,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
