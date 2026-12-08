import 'package:flutter/material.dart';

/// Shared icon sizing and visual-weight tokens.
abstract final class AppIconTheme {
  static const double inline = 18;
  static const double field = 21;
  static const double action = 24;
  static const double navigation = 24;
  static const double feature = 30;
  static const double emptyState = 56;
  static const double strokeWidth = 1.8;

  static Color resolveColor(BuildContext context, {required bool selected}) {
    final scheme = Theme.of(context).colorScheme;
    return selected ? scheme.primary : scheme.onSurfaceVariant;
  }
}
