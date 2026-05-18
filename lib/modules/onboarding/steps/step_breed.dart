import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/radii.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/haptics.dart';
import 'package:fetch_daily/modules/onboarding/onboarding_controller.dart';

class _BreedOption {
  final String key, name;
  const _BreedOption(this.key, this.name);
}

const _dogBreeds = [
  _BreedOption('cavoodle', 'Cavoodle'),
  _BreedOption('labrador', 'Labrador'),
  _BreedOption('dachshund', 'Dachshund'),
  _BreedOption('french_bulldog', 'French Bulldog'),
  _BreedOption('other_dog', 'Other dog'),
];

const _catBreeds = [
  _BreedOption('domestic_shorthair', 'Domestic Shorthair'),
  _BreedOption('ragdoll', 'Ragdoll'),
  _BreedOption('other_cat', 'Other cat'),
];

class StepBreed extends StatelessWidget {
  const StepBreed({super.key});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final c = Get.find<OnboardingController>();
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth - Space.md * 2 - Space.md) / 2;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: Space.xl),
          Text('What breed?', style: tt.displayMedium),
          const SizedBox(height: Space.sm),
          Text(
            'We have tailored routines for popular breeds',
            style: tt.bodyLarge?.copyWith(color: FetchColors.inkSoft),
          ),
          const SizedBox(height: Space.xl),
          Obx(() {
            final type = c.petType.value;
            final selected = c.breedKey.value;
            final breeds = type == 'cat' ? _catBreeds : _dogBreeds;

            return Wrap(
              spacing: Space.md,
              runSpacing: Space.md,
              children: breeds
                  .map((b) => _BreedCard(
                        breed: b,
                        isSelected: selected == b.key,
                        width: cardWidth,
                        onTap: () => c.breedKey.value = b.key,
                      ))
                  .toList(),
            );
          }),
          const SizedBox(height: Space.xl),
        ],
      ),
    );
  }
}

class _BreedCard extends StatefulWidget {
  final _BreedOption breed;
  final bool isSelected;
  final double width;
  final VoidCallback onTap;

  const _BreedCard({
    required this.breed,
    required this.isSelected,
    required this.width,
    required this.onTap,
  });

  @override
  State<_BreedCard> createState() => _BreedCardState();
}

class _BreedCardState extends State<_BreedCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final b = widget.breed;
    final isSelected = widget.isSelected;
    final isOther = b.key.startsWith('other_');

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
          width: widget.width,
          height: 130,
          decoration: BoxDecoration(
            color: isSelected ? FetchColors.pinkSubtle : FetchColors.surface,
            borderRadius: BorderRadius.circular(Radii.lg),
            border: Border.all(
              color: isSelected
                  ? FetchColors.pinkDeep
                  : FetchColors.inkFaint.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isOther)
                Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: FetchColors.pinkSubtle,
                  ),
                  child: const Icon(
                    Icons.pets,
                    size: 32,
                    color: FetchColors.inkSoft,
                  ),
                )
              else
                ClipOval(
                  child: Image.asset(
                    'assets/images/pets/${b.key}.webp',
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: 60,
                      height: 60,
                      color: FetchColors.pinkSubtle,
                    ),
                  ),
                ),
              const SizedBox(height: Space.sm),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.sm),
                child: Text(
                  b.name,
                  style: tt.labelLarge,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
