import 'package:flutter/material.dart';

extension AppThemeTokens on BuildContext {
  Color get surface => Theme.of(this).colorScheme.surface;
  Color get surfaceVariant => Theme.of(this).colorScheme.surfaceContainerHighest;
  Color get outline => Theme.of(this).colorScheme.outline;
  Color get textPrimary => Theme.of(this).colorScheme.onSurface;
  Color get textSecondary => Theme.of(this).colorScheme.onSurface.withValues(alpha: 0.7);
  Color get textTertiary => Theme.of(this).colorScheme.onSurface.withValues(alpha: 0.5);
}

