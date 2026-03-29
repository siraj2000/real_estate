import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class StepDot extends StatelessWidget {
  final bool active;
  const StepDot({super.key, required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: active ? AppColors.primary : const Color(0xFFE7EBF0),
        shape: BoxShape.circle,
      ),
      child: active
          ? const Icon(Icons.check, size: 10, color: Colors.white)
          : null,
    );
  }
}

class StepLine extends StatelessWidget {
  const StepLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        height: 3,
        decoration: BoxDecoration(
          color: const Color(0xFFE7EBF0),
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}
