import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/radii.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/haptics.dart';
import 'package:fetch_daily/core/utils/routine_icons.dart';
import 'package:fetch_daily/modules/routine_detail/routine_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class RoutineDetailView extends GetView<RoutineDetailController> {
  const RoutineDetailView({super.key});

  static String _fmt(TimeOfDay t) {
    final h = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m${t.period == DayPeriod.am ? 'am' : 'pm'}';
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final item = controller.item;
    final catName = item.category.name;
    final catLabel = catName[0].toUpperCase() + catName.substring(1);

    return Scaffold(
      backgroundColor: FetchColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── 1. Back button ───────────────────────────────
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
                      border: Border.all(color: FetchColors.inkFaint, width: 1),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 18,
                      color: FetchColors.ink,
                    ),
                  ),
                ),
              ),

              // ── 2. Detail card (no Hero) ─────────────────────
              Padding(
                padding: const EdgeInsets.only(
                  top: Space.sm,
                  left: Space.md,
                  right: Space.md,
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(Space.lg),
                  decoration: BoxDecoration(
                    color: FetchColors.surface,
                    borderRadius: BorderRadius.circular(Radii.lg),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Icon + title
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: FetchColors.pinkSubtle,
                              borderRadius: BorderRadius.circular(Radii.md),
                            ),
                            child: Center(
                              child: PhosphorIcon(
                                routineIcon(item.icon),
                                size: 30,
                                color: FetchColors.pinkDeep,
                              ),
                            ),
                          ),
                          const SizedBox(width: Space.md),
                          Flexible(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: tt.displayMedium,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: Space.xs),
                                Text(
                                  '${_fmt(item.suggestedTime)} · '
                                  '${item.durationMinutes} min',
                                  style: tt.bodyLarge?.copyWith(
                                    color: FetchColors.inkSoft,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: Space.md),
                      // Category chip
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          color: FetchColors.pinkSubtle,
                          borderRadius: BorderRadius.circular(Radii.pill),
                        ),
                        child: Text(
                          catLabel,
                          style: tt.labelSmall?.copyWith(
                            color: FetchColors.pinkDeep,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── 3. Why this matters ──────────────────────────
              if (item.note != null)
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
                        'WHY THIS MATTERS',
                        style: tt.labelSmall?.copyWith(
                          color: FetchColors.inkSoft,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: Space.sm),
                      Text(
                        item.note!,
                        style: tt.bodyLarge?.copyWith(
                          color: FetchColors.ink,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),

              // ── 4. Edit actions ──────────────────────────────
              Padding(
                padding: const EdgeInsets.only(
                  top: Space.xl,
                  left: Space.md,
                  right: Space.md,
                ),
                child: Column(
                  children: [
                    _ActionCard(
                      icon: Icons.access_time_rounded,
                      label: 'Edit time',
                      labelColor: FetchColors.ink,
                    ),
                    const SizedBox(height: Space.sm),
                    _ActionCard(
                      icon: Icons.swap_horiz_rounded,
                      label: 'Change activity',
                      labelColor: FetchColors.ink,
                    ),
                    const SizedBox(height: Space.sm),
                    _ActionCard(
                      icon: Icons.delete_outline_rounded,
                      label: 'Remove from routine',
                      labelColor: const Color(0xFFD94F4F),
                      isDestructive: true,
                    ),
                  ],
                ),
              ),

              // ── 5. Bottom padding ────────────────────────────
              const SizedBox(height: Space.xxl),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color labelColor;
  final bool isDestructive;

  const _ActionCard({
    required this.icon,
    required this.label,
    required this.labelColor,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        isDestructive ? FetchHaptics.medium() : FetchHaptics.light();
      },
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
            const Icon(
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
