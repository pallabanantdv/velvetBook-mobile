import 'package:flutter/material.dart';

import '../../core/constants/app_icons.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icon_theme.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_icon.dart';

class VelvetButton extends StatelessWidget {
  const VelvetButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.secondary = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final bool secondary;
  @override
  Widget build(BuildContext context) {
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
        Size(0, AppDimensions.minimumTouchTarget),
      ),
      shape: const WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: AppRadius.control),
      ),
    );
    return secondary
        ? OutlinedButton(style: style, onPressed: onPressed, child: Text(label))
        : FilledButton(style: style, onPressed: onPressed, child: Text(label));
  }
}

class VelvetIconButton extends StatelessWidget {
  const VelvetIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });
  final List<List<dynamic>> icon;
  final String label;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: onPressed,
    tooltip: label,
    icon: AppIcon(icon: icon, semanticLabel: label),
  );
}

class VelvetTextField extends StatelessWidget {
  const VelvetTextField({
    super.key,
    required this.label,
    this.controller,
    this.onChanged,
    this.search = false,
  });
  final String label;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final bool search;
  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    onChanged: onChanged,
    style: AppTypography.search,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: search
          ? const AppIcon(
              icon: AppIcons.search,
              size: AppIconTheme.field,
              excludeSemantics: true,
            )
          : null,
    ),
  );
}

class VelvetCard extends StatelessWidget {
  const VelvetCard({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.large),
    decoration: BoxDecoration(
      color: AppColors.surface,
      border: Border.all(color: AppColors.border),
      borderRadius: AppRadius.card,
      boxShadow: AppShadows.card,
    ),
    child: child,
  );
}

class VelvetChip extends StatelessWidget {
  const VelvetChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onSelected,
  });
  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  @override
  Widget build(BuildContext context) => FilterChip(
    label: Text(label),
    selected: selected,
    onSelected: onSelected,
  );
}

class VelvetEmptyState extends StatelessWidget {
  const VelvetEmptyState({super.key, required this.message});
  final String message;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(AppSpacing.large),
    child: Text(
      message,
      textAlign: TextAlign.center,
      style: const TextStyle(color: AppColors.textSecondary),
    ),
  );
}

class VelvetNavigationBar extends StatelessWidget {
  const VelvetNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  @override
  Widget build(BuildContext context) => NavigationBar(
    selectedIndex: selectedIndex,
    onDestinationSelected: onDestinationSelected,
    destinations: const [
      NavigationDestination(
        icon: AppIcon(icon: AppIcons.home, excludeSemantics: true),
        label: 'Home',
      ),
      NavigationDestination(
        icon: AppIcon(icon: AppIcons.deals, excludeSemantics: true),
        label: 'Deals',
      ),
    ],
  );
}

class VelvetBadge extends StatelessWidget {
  const VelvetBadge({super.key, required this.label});
  final String label;
  @override
  Widget build(BuildContext context) =>
      Chip(label: Text(label), visualDensity: VisualDensity.compact);
}

class VelvetListItem extends StatelessWidget {
  const VelvetListItem({
    super.key,
    required this.title,
    this.subtitle,
    this.onTap,
  });
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(title),
    subtitle: subtitle == null ? null : Text(subtitle!),
    onTap: onTap,
  );
}

class VelvetTabs extends StatelessWidget {
  const VelvetTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
  });
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: [
        for (var i = 0; i < labels.length; i++)
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.small),
            child: ChoiceChip(
              label: Text(labels[i]),
              selected: i == selectedIndex,
              onSelected: (_) => onSelected(i),
            ),
          ),
      ],
    ),
  );
}
