import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/haptics.dart';
import 'package:fetch_daily/modules/onboarding/onboarding_controller.dart';

class StepAge extends StatelessWidget {
  const StepAge({super.key});

  String _stageLabel(int years, String type) {
    if (years <= 1) return type == 'cat' ? 'Kitten' : 'Puppy';
    if (type == 'cat') return years <= 10 ? 'Adult' : 'Senior';
    return years <= 7 ? 'Adult' : 'Senior';
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final c = Get.find<OnboardingController>();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: Space.xl),
          Text('How old is your pet?', style: tt.displayMedium),
          const SizedBox(height: Space.sm),
          Text(
            'Age affects how we pace their routine',
            style: tt.bodyLarge?.copyWith(color: FetchColors.inkSoft),
          ),
          const SizedBox(height: Space.xxl),
          Obx(() {
            final age = c.ageYears.value;
            final type = c.petType.value;

            return Column(
              children: [
                // Age number
                Center(
                  child: Column(
                    children: [
                      Text(
                        '$age',
                        style: tt.displayLarge
                            ?.copyWith(color: FetchColors.ink),
                      ),
                      Text(
                        'years old',
                        style: tt.bodyLarge
                            ?.copyWith(color: FetchColors.inkSoft),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Space.xl),
                // Stepper buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Opacity(
                      opacity: age > 0 ? 1.0 : 0.3,
                      child: GestureDetector(
                        onTap: age > 0
                            ? () {
                                FetchHaptics.light();
                                c.ageYears.value--;
                              }
                            : null,
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: FetchColors.surface,
                            border: Border.all(
                              color: FetchColors.inkFaint,
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            Icons.remove,
                            color: FetchColors.ink,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: Space.xl),
                    GestureDetector(
                      onTap: age < 20
                          ? () {
                              FetchHaptics.light();
                              c.ageYears.value++;
                            }
                          : null,
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: FetchColors.pinkDeep,
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Space.lg),
                // Stage label
                Center(
                  child: Text(
                    _stageLabel(age, type),
                    style: tt.bodyMedium
                        ?.copyWith(color: FetchColors.inkSoft),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
