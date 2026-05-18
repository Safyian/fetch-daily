import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/radii.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/haptics.dart';
import 'package:fetch_daily/modules/onboarding/onboarding_controller.dart';

const _dogConditions = [
  'Hip or joint issues',
  'Dental sensitivity',
  'Ear infections',
  'Weight management',
  'Anxiety',
  'Skin conditions',
  'Heart condition',
  'Spinal issues (IVDD)',
];

const _catConditions = [
  'Dental sensitivity',
  'Urinary issues',
  'Weight management',
  'Hairballs',
  'Anxiety',
  'Heart condition',
  'Kidney disease',
];

class StepConditions extends StatelessWidget {
  const StepConditions({super.key});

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
          Text('Anything we should know?', style: tt.displayMedium),
          const SizedBox(height: Space.sm),
          Text(
            'Optional — helps us add reminders that matter',
            style: tt.bodyLarge?.copyWith(color: FetchColors.inkSoft),
          ),
          const SizedBox(height: Space.xl),
          Obx(() {
            final type = c.petType.value;
            final selected = Set<String>.from(c.conditions);
            final list =
                type == 'cat' ? _catConditions : _dogConditions;

            return Wrap(
              spacing: Space.sm,
              runSpacing: Space.sm,
              children: list.map((condition) {
                final isSelected = selected.contains(condition);
                return GestureDetector(
                  onTap: () {
                    FetchHaptics.light();
                    if (c.conditions.contains(condition)) {
                      c.conditions.remove(condition);
                    } else {
                      c.conditions.add(condition);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? FetchColors.pinkSubtle
                          : FetchColors.surface,
                      borderRadius: BorderRadius.circular(Radii.pill),
                      border: Border.all(
                        color: isSelected
                            ? FetchColors.pinkDeep
                            : FetchColors.inkFaint.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      condition,
                      style: tt.labelLarge?.copyWith(
                        color: isSelected
                            ? FetchColors.pinkDeep
                            : FetchColors.inkSoft,
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          }),
          const SizedBox(height: Space.xl),
          Center(
            child: Text(
              "This won't affect your insurance policy —\nit's just for your routine 🐾",
              style: tt.bodyMedium?.copyWith(color: FetchColors.inkSoft),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: Space.xl),
        ],
      ),
    );
  }
}
