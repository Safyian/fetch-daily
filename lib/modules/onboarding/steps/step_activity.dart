import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/radii.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/haptics.dart';
import 'package:fetch_daily/modules/onboarding/onboarding_controller.dart';

class _ActivityOption {
  final String key, title, subtitle;
  final IconData icon;
  const _ActivityOption(this.key, this.icon, this.title, this.subtitle);
}

const _options = [
  _ActivityOption(
    'low',
    Icons.bedtime_rounded,
    'Easy going',
    'Short walks, gentle play',
  ),
  _ActivityOption(
    'moderate',
    Icons.directions_walk_rounded,
    'Active',
    'Daily walks, regular play',
  ),
  _ActivityOption(
    'high',
    Icons.directions_run_rounded,
    'Very active',
    'Long runs, lots of play',
  ),
];

class StepActivity extends StatelessWidget {
  const StepActivity({super.key});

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
          Text('How active is your pet?', style: tt.displayMedium),
          const SizedBox(height: Space.sm),
          Text(
            "We'll adjust the intensity of their routine",
            style: tt.bodyLarge?.copyWith(color: FetchColors.inkSoft),
          ),
          const SizedBox(height: Space.xl),
          Obx(() {
            final selected = c.activityLevel.value;
            return Column(
              children: _options
                  .map((opt) => Padding(
                        padding: const EdgeInsets.only(bottom: Space.md),
                        child: _ActivityCard(
                          option: opt,
                          isSelected: selected == opt.key,
                          onTap: () => c.activityLevel.value = opt.key,
                        ),
                      ))
                  .toList(),
            );
          }),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatefulWidget {
  final _ActivityOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const _ActivityCard({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_ActivityCard> createState() => _ActivityCardState();
}

class _ActivityCardState extends State<_ActivityCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final opt = widget.option;
    final isSelected = widget.isSelected;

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
          width: double.infinity,
          padding: const EdgeInsets.all(Space.md),
          decoration: BoxDecoration(
            color: isSelected ? FetchColors.pinkSubtle : FetchColors.surface,
            borderRadius: BorderRadius.circular(Radii.md),
            border: Border.all(
              color: isSelected
                  ? FetchColors.pinkDeep
                  : FetchColors.inkFaint.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? FetchColors.pinkDeep
                      : FetchColors.pinkSubtle,
                ),
                child: Icon(
                  opt.icon,
                  size: 22,
                  color: isSelected ? Colors.white : FetchColors.inkSoft,
                ),
              ),
              const SizedBox(width: Space.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      opt.title,
                      style: tt.titleLarge?.copyWith(color: FetchColors.ink),
                    ),
                    Text(
                      opt.subtitle,
                      style: tt.bodyMedium?.copyWith(color: FetchColors.inkSoft),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: Space.sm),
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? FetchColors.pinkDeep : Colors.transparent,
                  border: Border.all(
                    color: isSelected ? FetchColors.pinkDeep : FetchColors.inkFaint,
                    width: 2,
                  ),
                ),
                child: isSelected
                    ? const Icon(Icons.check, size: 12, color: Colors.white)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
