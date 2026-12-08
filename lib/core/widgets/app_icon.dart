import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import '../theme/app_icon_theme.dart';

/// Renders a consistently weighted Hugeicons icon with theme-aware colour and
/// optional selected-state semantics.
class AppIcon extends StatelessWidget {
  const AppIcon({
    super.key,
    required this.icon,
    this.selectedIcon,
    this.size = AppIconTheme.action,
    this.color,
    this.selected = false,
    this.semanticLabel,
    this.excludeSemantics = false,
  });

  final List<List<dynamic>> icon;
  final List<List<dynamic>>? selectedIcon;
  final double size;
  final Color? color;
  final bool selected;
  final String? semanticLabel;
  final bool excludeSemantics;

  @override
  Widget build(BuildContext context) {
    final effectiveColor =
        color ?? AppIconTheme.resolveColor(context, selected: selected);
    final child = HugeIcon(
      icon: selected && selectedIcon != null ? selectedIcon! : icon,
      size: size,
      color: effectiveColor,
      strokeWidth: AppIconTheme.strokeWidth,
    );
    if (excludeSemantics) return ExcludeSemantics(child: child);
    if (semanticLabel == null) return child;
    return Semantics(label: semanticLabel, image: true, child: child);
  }
}
