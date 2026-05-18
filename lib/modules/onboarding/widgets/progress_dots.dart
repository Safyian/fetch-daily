import 'package:flutter/material.dart';

class ProgressDots extends StatelessWidget {
  final int total;
  final int current;

  const ProgressDots({super.key, required this.total, required this.current});

  @override
  Widget build(BuildContext context) {
    // TODO: Row of dots — filled for completed steps, outlined for upcoming
    return const SizedBox.shrink();
  }
}
