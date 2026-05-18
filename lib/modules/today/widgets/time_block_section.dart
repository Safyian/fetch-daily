import 'package:flutter/material.dart';
import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/radii.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/time_block.dart';
import 'package:fetch_daily/data/models/routine_item.dart';
import 'package:fetch_daily/modules/today/widgets/routine_card.dart';

class TimeBlockSection extends StatelessWidget {
  final TimeBlock timeBlock;
  final List<RoutineItem> items;
  final Set<String> completedIds;
  final String? nowItemId;
  final void Function(String) onToggle;

  const TimeBlockSection({
    super.key,
    required this.timeBlock,
    required this.items,
    required this.completedIds,
    required this.nowItemId,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: Space.xl, bottom: Space.sm),
          child: Text(
            timeBlock.label,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: FetchColors.ink,
                ),
          ),
        ),
        for (int i = 0; i < items.length; i++) ...[
          if (items[i].id == nowItemId)
            ClipRRect(
              borderRadius: BorderRadius.circular(Radii.md),
              child: Container(
                decoration: BoxDecoration(
                  color: FetchColors.surface,
                  border: const Border(
                    left: BorderSide(
                        color: FetchColors.pinkDeep, width: 3),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 12,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: RoutineCard(
                  item: items[i],
                  isCompleted: completedIds.contains(items[i].id),
                  onToggle: () => onToggle(items[i].id),
                ),
              ),
            )
          else
            RoutineCard(
              item: items[i],
              isCompleted: completedIds.contains(items[i].id),
              onToggle: () => onToggle(items[i].id),
            ),
          if (i < items.length - 1) const SizedBox(height: Space.sm),
        ],
      ],
    );
  }
}
