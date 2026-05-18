import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/radii.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/core/utils/haptics.dart';
import 'package:fetch_daily/core/utils/time_block.dart';
import 'package:fetch_daily/modules/today/today_controller.dart';
import 'package:fetch_daily/modules/today/widgets/now_card.dart';
import 'package:fetch_daily/modules/today/widgets/time_block_section.dart';
import 'package:fetch_daily/routes/app_routes.dart';

class TodayView extends GetView<TodayController> {
  const TodayView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Obx(() {
          if (controller.isLoading.value) return _buildSkeleton(context);
          return _buildContent(context);
        }),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: Space.md),
      child: Obx(() {
        final block = TimeBlock.current();
        final nowItem = controller.nowItem;
        final completedIds = Set<String>.from(controller.completedToday);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.only(top: Space.lg),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        block.greeting,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: FetchColors.inkSoft),
                      ),
                      Text(
                        controller.petName,
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                    ],
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      FetchHaptics.light();
                      Get.toNamed(AppRoutes.profile);
                    },
                    child: _PetPhoto(
                      photoPath: controller.petPhotoPath,
                      initial: controller.petName.isNotEmpty
                          ? controller.petName[0].toUpperCase()
                          : 'C',
                    ),
                  ),
                ],
              ),
            ),

            // Streak chip
            Padding(
              padding: const EdgeInsets.only(top: Space.md),
              child: _StreakChip(count: controller.streakDays),
            ),

            // Now card — tappable for detail; check button inside handles completion
            Padding(
              padding: const EdgeInsets.only(top: Space.lg),
              child: GestureDetector(
                onTap: nowItem != null
                    ? () {
                        FetchHaptics.light();
                        Get.toNamed(AppRoutes.routineDetail, arguments: nowItem);
                      }
                    : null,
                child: NowCard(
                  currentItem: nowItem,
                  timeBlock: block,
                  isCompleted:
                      nowItem != null && completedIds.contains(nowItem.id),
                  onComplete: nowItem != null
                      ? () => controller.toggleComplete(nowItem.id)
                      : null,
                  petName: controller.petName,
                  nextUpLabel: controller.nextMorningLabel,
                ),
              ),
            ),

            // Time-block sections
            for (final tb in TimeBlock.values)
              TimeBlockSection(
                timeBlock: tb,
                items: controller.itemsFor(tb),
                completedIds: completedIds,
                nowItemId: nowItem?.id,
                onToggle: controller.toggleComplete,
              ),

            const SizedBox(height: Space.xxl),
          ],
        );
      }),
    );
  }

  Widget _buildSkeleton(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: Space.lg),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ShimmerBox(width: 80, height: 14),
                  const SizedBox(height: 6),
                  _ShimmerBox(width: 200, height: 28),
                ],
              ),
              const Spacer(),
              _ShimmerBox(width: 48, height: 48, isCircle: true),
            ],
          ),
          const SizedBox(height: Space.md),
          _ShimmerBox(width: 120, height: 32),
          const SizedBox(height: Space.lg),
          _ShimmerBox(width: double.infinity, height: 140),
          const SizedBox(height: Space.xl),
          _ShimmerBox(width: 100, height: 20),
          const SizedBox(height: Space.sm),
          _ShimmerBox(width: double.infinity, height: 72),
          const SizedBox(height: Space.sm),
          _ShimmerBox(width: double.infinity, height: 72),
          const SizedBox(height: Space.sm),
          _ShimmerBox(width: double.infinity, height: 72),
        ],
      ),
    );
  }
}

class _ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final bool isCircle;

  const _ShimmerBox({
    required this.width,
    required this.height,
    this.isCircle = false,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFEEEEEE),
      highlightColor: const Color(0xFFF5F5F5),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(isCircle ? height / 2 : Radii.md),
        ),
      ),
    );
  }
}

class _PetPhoto extends StatelessWidget {
  final String? photoPath;
  final String initial;

  const _PetPhoto({this.photoPath, required this.initial});

  Widget _fallback(BuildContext context) => ColoredBox(
        color: FetchColors.pinkSubtle,
        child: Center(
          child: Text(
            initial,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(color: FetchColors.ink),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(shape: BoxShape.circle),
      child: photoPath != null
          ? Image.asset(
              photoPath!,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => _fallback(context),
            )
          : _fallback(context),
    );
  }
}

class _StreakChip extends StatelessWidget {
  final int count;
  const _StreakChip({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      decoration: BoxDecoration(
        color: FetchColors.pinkSubtle,
        borderRadius: BorderRadius.circular(Radii.pill),
      ),
      child: Text(
        '🔥 $count day streak',
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: FetchColors.pinkDeep,
            ),
      ),
    );
  }
}
