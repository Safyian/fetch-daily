import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/radii.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/haptics.dart';
import 'package:fetch_daily/core/utils/time_block.dart';
import 'package:fetch_daily/data/models/routine_item.dart';
import 'package:flutter/material.dart';

class NowCard extends StatelessWidget {
  final RoutineItem? currentItem;
  final TimeBlock timeBlock;
  final bool isCompleted;
  final VoidCallback? onComplete;
  final String petName;
  final String? nextUpLabel;

  const NowCard({
    super.key,
    required this.currentItem,
    required this.timeBlock,
    required this.isCompleted,
    this.onComplete,
    this.petName = 'Your pet',
    this.nextUpLabel,
  });

  LinearGradient get _gradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: switch (timeBlock) {
      TimeBlock.morning => [
        FetchColors.peach.withValues(alpha: 0.5),
        FetchColors.cream,
      ],
      TimeBlock.afternoon => [FetchColors.cream, FetchColors.pinkSubtle],
      TimeBlock.evening => [
        FetchColors.dusk.withValues(alpha: 0.4),
        FetchColors.pinkSubtle,
      ],
    },
  );

  static String _fmt(TimeOfDay t) {
    final h = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m${t.period == DayPeriod.am ? 'am' : 'pm'}';
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final item = currentItem;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Radii.lg),
        gradient: _gradient,
      ),
      child: item == null
          ? Padding(
              padding: const EdgeInsets.all(Space.lg),
              child: _buildEmpty(tt),
            )
          : _buildContent(tt, item),
    );
  }

  Widget _buildEmpty(TextTheme tt) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("All done for today 🌙", style: tt.displayMedium),
        const SizedBox(height: 4),
        if (nextUpLabel != null)
          Text(
            nextUpLabel!,
            style: tt.bodyMedium?.copyWith(color: FetchColors.inkSoft),
          ),
      ],
    );
  }

  Widget _buildContent(TextTheme tt, RoutineItem item) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(Space.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'RIGHT NOW',
                style: tt.labelSmall?.copyWith(
                  color: FetchColors.inkSoft,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(item.title, style: tt.displayMedium),
              const SizedBox(height: 8),
              Text(
                '${item.durationMinutes} min · ${_fmt(item.suggestedTime)}',
                style: tt.bodyMedium?.copyWith(color: FetchColors.inkSoft),
              ),
              const SizedBox(height: 72),
            ],
          ),
        ),
        Positioned(
          bottom: Space.md,
          right: Space.md,
          child: _NowCheckButton(isCompleted: isCompleted, onTap: onComplete),
        ),
      ],
    );
  }
}

class _NowCheckButton extends StatelessWidget {
  final bool isCompleted;
  final VoidCallback? onTap;

  const _NowCheckButton({required this.isCompleted, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FetchHaptics.light();
        onTap?.call();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isCompleted ? FetchColors.mint : Colors.transparent,
          border: Border.all(
            color: isCompleted ? FetchColors.mint : FetchColors.pinkDeep,
            width: 2,
          ),
        ),
        child: isCompleted
            ? const Icon(Icons.check_rounded, size: 24, color: Colors.white)
            : null,
      ),
    );
  }
}
