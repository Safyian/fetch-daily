import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/radii.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/haptics.dart';
import 'package:fetch_daily/core/utils/routine_icons.dart';
import 'package:fetch_daily/data/models/routine_item.dart';
import 'package:fetch_daily/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class RoutineCard extends StatelessWidget {
  final RoutineItem item;
  final bool isCompleted;
  final VoidCallback? onTap;
  final VoidCallback? onToggle;

  const RoutineCard({
    super.key,
    required this.item,
    required this.isCompleted,
    this.onTap,
    this.onToggle,
  });

  static String _fmt(TimeOfDay t) {
    final h = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m${t.period == DayPeriod.am ? 'am' : 'pm'}';
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: () {
        FetchHaptics.light();
        Get.toNamed(AppRoutes.routineDetail, arguments: item);
      },
      child: Hero(
        tag: 'routine_card_${item.id}',
        child: Material(
          type: MaterialType.transparency,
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
            padding: const EdgeInsets.all(Space.md),
            child: Row(
              children: [
                // Icon container
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: FetchColors.pinkSubtle,
                    borderRadius: BorderRadius.circular(Radii.sm),
                  ),
                  child: Center(
                    child: PhosphorIcon(
                      routineIcon(item.icon),
                      size: 22,
                      color: FetchColors.pinkDeep,
                    ),
                  ),
                ),
                const SizedBox(width: Space.md),
                // Title + time
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: tt.titleLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${_fmt(item.suggestedTime)} · ${item.durationMinutes} min',
                        style: tt.bodyMedium?.copyWith(
                          color: FetchColors.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: Space.sm),
                // Check toggle — inner GestureDetector wins hit-test over the outer nav tap
                GestureDetector(
                  onTap: () {
                    FetchHaptics.light();
                    onToggle?.call();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCompleted ? FetchColors.mint : Colors.transparent,
                      border: Border.all(
                        color: isCompleted ? FetchColors.mint : FetchColors.inkFaint,
                        width: 1.5,
                      ),
                    ),
                    child: isCompleted
                        ? const Icon(Icons.check_rounded, color: Colors.white, size: 16)
                        : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
