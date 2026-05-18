import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/radii.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/haptics.dart';
import 'package:fetch_daily/modules/onboarding/onboarding_controller.dart';

class StepPetType extends StatelessWidget {
  const StepPetType({super.key});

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
          Text(
            'Who are we building\na routine for?',
            style: tt.displayMedium,
          ),
          const SizedBox(height: Space.sm),
          Text(
            "We'll personalise everything to their needs",
            style: tt.bodyLarge?.copyWith(color: FetchColors.inkSoft),
          ),
          const SizedBox(height: Space.xl),
          Obx(() {
            final selected = c.petType.value;
            return Row(
              children: [
                Expanded(
                  child: _PetCard(
                    label: 'Dog',
                    imagePath: 'assets/images/pets/cavoodle.webp',
                    selected: selected == 'dog',
                    onTap: () => c.petType.value = 'dog',
                  ),
                ),
                const SizedBox(width: Space.md),
                Expanded(
                  child: _PetCard(
                    label: 'Cat',
                    imagePath: 'assets/images/pets/domestic_shorthair.webp',
                    selected: selected == 'cat',
                    onTap: () => c.petType.value = 'cat',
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

class _PetCard extends StatefulWidget {
  final String label;
  final String imagePath;
  final bool selected;
  final VoidCallback onTap;

  const _PetCard({
    required this.label,
    required this.imagePath,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_PetCard> createState() => _PetCardState();
}

class _PetCardState extends State<_PetCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {
        FetchHaptics.light();
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        child: Container(
          height: 160,
          decoration: BoxDecoration(
            color: widget.selected ? FetchColors.pinkSubtle : FetchColors.surface,
            borderRadius: BorderRadius.circular(Radii.lg),
            border: Border.all(
              color: widget.selected
                  ? FetchColors.pinkDeep
                  : FetchColors.inkFaint.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(Radii.md),
                child: Image.asset(
                  widget.imagePath,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    width: 80,
                    height: 80,
                    color: FetchColors.pinkSubtle,
                  ),
                ),
              ),
              const SizedBox(height: Space.sm),
              Text(
                widget.label,
                style: tt.titleLarge?.copyWith(
                  color: widget.selected ? FetchColors.ink : FetchColors.inkSoft,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
