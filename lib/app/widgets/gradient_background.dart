import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  const GradientBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = isDark
        ? const [
            Color(0xFF0A0F14),
            Color(0xFF0F1D1A),
            Color(0xFF060708),
          ]
        : const [
            Color(0xFFF7FAFC),
            Color(0xFFE8F3EE),
            Color(0xFFF4F6FA),
          ];

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: child,
    );
  }
}

class GradientLayer extends StatelessWidget {
  const GradientLayer({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: const SizedBox.expand(),
    );
  }
}

class AccentGradientLayer extends StatelessWidget {
  const AccentGradientLayer({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final opacity = isDark ? 0.28 : 0.22;

    return IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.center,
            colors: [
              color.withValues(alpha: opacity),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }
}

