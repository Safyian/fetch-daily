import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/spacing.dart';
import 'package:fetch_daily/modules/building_routine/building_routine_controller.dart';

class BuildingRoutineView extends GetView<BuildingRoutineController> {
  const BuildingRoutineView({super.key});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: FetchColors.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                controller.breedTagline,
                style: tt.displayMedium?.copyWith(color: FetchColors.ink),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Space.xl),
              const _LoadingDots(),
              const SizedBox(height: Space.xl),
              Obx(() => Text(
                    controller.currentMessage,
                    style: tt.bodyLarge
                        ?.copyWith(color: FetchColors.inkSoft),
                    textAlign: TextAlign.center,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingDots extends StatefulWidget {
  const _LoadingDots();

  @override
  State<_LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<_LoadingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final List<Animation<double>> _opacities;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )..repeat();

    _opacities = List.generate(3, (i) {
      final start = i / 3;
      final end = (i + 1) / 3;
      return Tween<double>(begin: 0.3, end: 1.0).animate(
        CurvedAnimation(
          parent: _ctrl,
          curve: Interval(start, end, curve: Curves.easeInOut),
        ),
      );
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            return Padding(
              padding: EdgeInsets.only(left: i > 0 ? Space.sm : 0),
              child: Opacity(
                opacity: _opacities[i].value,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: FetchColors.pinkDeep,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
