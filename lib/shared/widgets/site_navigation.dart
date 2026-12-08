import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_icons.dart';
import '../../core/theme/app_icon_theme.dart';
import '../../core/theme/app_navigation_tokens.dart';
import '../../core/widgets/app_icon.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;
  static const _items = [
    (label: 'Home', icon: AppIcons.home),
    (label: 'Deals', icon: AppIcons.deals),
    (label: 'Messages', icon: AppIcons.messages),
    (label: 'Bookings', icon: AppIcons.bookings),
    (label: 'Services', icon: AppIcons.services),
  ];

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      return const SizedBox.shrink();
    }
    final scheme = Theme.of(context).colorScheme;
    final dark = scheme.brightness == Brightness.dark;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppNavigationTokens.duration;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppNavigationTokens.horizontalMargin,
        0,
        AppNavigationTokens.horizontalMargin,
        MediaQuery.paddingOf(context).bottom + AppNavigationTokens.bottomMargin,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppNavigationTokens.maxWidth,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppNavigationTokens.radius),
            boxShadow: [
              BoxShadow(
                color: scheme.shadow.withValues(alpha: 0.12),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppNavigationTokens.radius),
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: AppNavigationTokens.blur,
                sigmaY: AppNavigationTokens.blur,
              ),
              child: Container(
                height: 68,
                padding: const EdgeInsets.all(AppNavigationTokens.barPadding),
                decoration: BoxDecoration(
                  color: scheme.surface.withValues(alpha: dark ? 0.76 : 0.72),
                  borderRadius: BorderRadius.circular(
                    AppNavigationTokens.radius,
                  ),
                  border: Border.all(
                    color: (dark ? Colors.white : scheme.surface).withValues(
                      alpha: dark ? 0.2 : 0.7,
                    ),
                  ),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth / _items.length;
                    return Stack(
                      children: [
                        AnimatedPositionedDirectional(
                          duration: duration,
                          curve: AppNavigationTokens.curve,
                          start: width * navigationShell.currentIndex,
                          top: 0,
                          bottom: 0,
                          width: width,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 3,
                              vertical: 3,
                            ),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: scheme.primary.withValues(
                                  alpha: dark ? 0.24 : 0.12,
                                ),
                                border: Border.all(
                                  color: scheme.primary.withValues(alpha: 0.12),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            for (var index = 0; index < _items.length; index++)
                              Expanded(
                                child: _NavItem(
                                  label: _items[index].label,
                                  icon: _items[index].icon,
                                  selected:
                                      index == navigationShell.currentIndex,
                                  duration: duration,
                                  onTap: () {
                                    if (index == navigationShell.currentIndex) {
                                      return;
                                    }
                                    HapticFeedback.selectionClick();
                                    navigationShell.goBranch(index);
                                  },
                                ),
                              ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.duration,
    required this.onTap,
  });
  final String label;
  final List<List<dynamic>> icon;
  final bool selected;
  final Duration duration;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = selected ? scheme.primary : scheme.onSurfaceVariant;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                scale: selected ? 1.07 : 1,
                duration: duration,
                curve: AppNavigationTokens.curve,
                child: TweenAnimationBuilder<Color?>(
                  tween: ColorTween(end: color),
                  duration: duration,
                  builder: (_, value, _) => AppIcon(
                    icon: icon,
                    size: AppIconTheme.navigation,
                    color: value,
                    excludeSemantics: true,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              AnimatedDefaultTextStyle(
                duration: duration,
                style: Theme.of(context).textTheme.labelSmall!.copyWith(
                  color: color,
                  fontSize: 10,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
