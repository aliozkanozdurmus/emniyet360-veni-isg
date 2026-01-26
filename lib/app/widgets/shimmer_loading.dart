import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    final base = context.surfaceVariant.withValues(alpha: 0.65);
    final highlight = context.surface.withValues(alpha: 0.95);

    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          _ShimmerBar(height: 22, width: 180),
          const SizedBox(height: AppSpacing.md),
          _ShimmerCard(height: 140),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: const [
              Expanded(child: _ShimmerCard(height: 90)),
              SizedBox(width: AppSpacing.md),
              Expanded(child: _ShimmerCard(height: 90)),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _ShimmerCard(height: 120),
          const SizedBox(height: AppSpacing.md),
          _ShimmerBar(height: 18, width: 140),
          const SizedBox(height: AppSpacing.sm),
          ...List.generate(
            4,
            (index) => const Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.sm),
              child: _ShimmerCard(height: 72),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  const _ShimmerCard({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
    );
  }
}

class _ShimmerBar extends StatelessWidget {
  const _ShimmerBar({required this.height, required this.width});

  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
