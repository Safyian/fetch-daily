import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/radii.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/haptics.dart';
import 'package:fetch_daily/data/repositories/pet_repository.dart';
import 'package:fetch_daily/modules/profile/profile_controller.dart';
import 'package:fetch_daily/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  void _showEditNameDialog(BuildContext context) {
    final textCtrl = TextEditingController(text: controller.petName);
    Get.dialog(
      AlertDialog(
        title: const Text('Edit name'),
        content: TextField(
          controller: textCtrl,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(hintText: 'Pet name'),
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              FetchHaptics.medium();
              await controller.updatePetName(textCtrl.text.trim());
              Get.back();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showStartOverDialog() {
    Get.dialog(
      AlertDialog(
        backgroundColor: FetchColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radii.lg),
        ),
        title: Text(
          'Start over?',
          style: Theme.of(Get.context!).textTheme.titleLarge,
        ),
        content: Text(
          'This will clear your current routine and '
          'take you back to setup.',
          style: Theme.of(
            Get.context!,
          ).textTheme.bodyMedium?.copyWith(color: FetchColors.inkSoft),
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text(
              'Cancel',
              style: TextStyle(color: FetchColors.inkSoft),
            ),
          ),
          TextButton(
            onPressed: () async {
              FetchHaptics.medium();
              Get.back();
              await Get.find<PetRepository>().clearPet();
              Get.offAllNamed(AppRoutes.onboarding);
            },
            child: const Text(
              'Start over',
              style: TextStyle(color: Color(0xFFD94F4F)),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: FetchColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Obx(() {
            // Access currentPet.value to register Obx dependency
            final _ = controller.currentPet.value;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── 1. Header row ────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Space.md,
                    vertical: Space.md,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      FetchHaptics.light();
                      Get.back();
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

                // ── 2. Pet hero ──────────────────────────
                Padding(
                  padding: const EdgeInsets.only(top: Space.lg),
                  child: Center(
                    child: Column(
                      children: [
                        _PetAvatar(
                          photoPath: controller.photoPath,
                          initial: controller.petName.isNotEmpty
                              ? controller.petName[0].toUpperCase()
                              : 'P',
                        ),
                        const SizedBox(height: Space.md),
                        Text(
                          controller.petName,
                          style: tt.displayMedium?.copyWith(
                            color: FetchColors.ink,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: Space.xs),
                        Text(
                          '${controller.breedDisplay} · ${controller.ageDisplay}',
                          style: tt.bodyMedium?.copyWith(
                            color: FetchColors.inkSoft,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),

                // ── 3. Watchpoints ───────────────────────
                if (controller.watchpoints.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.only(
                      top: Space.xl,
                      left: Space.md,
                      right: Space.md,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'FETCH IS WATCHING FOR',
                          style: tt.labelSmall?.copyWith(
                            color: FetchColors.inkSoft,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: Space.sm),
                        Wrap(
                          spacing: Space.sm,
                          runSpacing: Space.sm,
                          children: controller.watchpoints
                              .map(
                                (w) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: FetchColors.pinkSubtle,
                                    borderRadius: BorderRadius.circular(
                                      Radii.pill,
                                    ),
                                  ),
                                  child: Text(
                                    w,
                                    style: tt.labelLarge?.copyWith(
                                      color: FetchColors.pinkDeep,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ],

                // ── 4. Actions ───────────────────────────
                Padding(
                  padding: const EdgeInsets.only(
                    top: Space.xl,
                    left: Space.md,
                    right: Space.md,
                  ),
                  child: Column(
                    children: [
                      _ActionCard(
                        icon: Icons.edit_outlined,
                        label: 'Edit pet name',
                        labelColor: FetchColors.ink,
                        onTap: () {
                          FetchHaptics.light();
                          _showEditNameDialog(context);
                        },
                      ),
                      const SizedBox(height: Space.sm),
                      _ActionCard(
                        icon: PhosphorIconsDuotone.arrowCounterClockwise,
                        label: 'Start over',
                        labelColor: const Color(0xFFD94F4F),
                        onTap: () {
                          FetchHaptics.light();
                          _showStartOverDialog();
                        },
                      ),
                    ],
                  ),
                ),

                // ── 5. Bottom padding ─────────────────────
                const SizedBox(height: Space.xxl),
              ],
            );
          }),
        ),
      ),
    );
  }
}

class _PetAvatar extends StatelessWidget {
  final String? photoPath;
  final String initial;

  const _PetAvatar({this.photoPath, required this.initial});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    return Container(
      width: 96,
      height: 96,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(shape: BoxShape.circle),
      child: photoPath != null
          ? Image.asset(
              photoPath!,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => _fallback(tt),
            )
          : _fallback(tt),
    );
  }

  Widget _fallback(TextTheme tt) => ColoredBox(
    color: FetchColors.pinkSubtle,
    child: Center(
      child: Text(
        initial,
        style: tt.displayMedium?.copyWith(color: FetchColors.ink),
      ),
    ),
  );
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color labelColor;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.label,
    required this.labelColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: FetchColors.surface,
          borderRadius: BorderRadius.circular(Radii.md),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.md,
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: labelColor),
            const SizedBox(width: Space.md),
            Expanded(
              child: Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: labelColor),
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: FetchColors.inkFaint,
            ),
          ],
        ),
      ),
    );
  }
}
