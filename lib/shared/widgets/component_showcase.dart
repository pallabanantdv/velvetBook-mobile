import 'package:flutter/material.dart';

import '../../core/constants/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import 'velvet_components.dart';

class ComponentShowcase extends StatefulWidget {
  const ComponentShowcase({super.key});
  @override
  State<ComponentShowcase> createState() => _ComponentShowcaseState();
}

class _ComponentShowcaseState extends State<ComponentShowcase> {
  bool selected = false;
  int destination = 0;
  int tab = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Component showcase')),
    bottomNavigationBar: VelvetNavigationBar(
      selectedIndex: destination,
      onDestinationSelected: (value) => setState(() => destination = value),
    ),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.large),
        children: [
          const Text('VelvetBook', style: AppTypography.display),
          const SizedBox(height: AppSpacing.large),
          Wrap(
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: [
              VelvetButton(label: 'Book Now', onPressed: () {}),
              VelvetButton(
                label: 'Services',
                secondary: true,
                onPressed: () {},
              ),
              const VelvetButton(label: 'Disabled', onPressed: null),
              VelvetIconButton(
                icon: AppIcons.bookmark,
                label: 'Save',
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.large),
          const VelvetTextField(label: 'Search services', search: true),
          const SizedBox(height: AppSpacing.medium),
          const VelvetTextField(label: 'Message'),
          const SizedBox(height: AppSpacing.large),
          VelvetTabs(
            labels: const ['Service', 'Product'],
            selectedIndex: tab,
            onSelected: (value) => setState(() => tab = value),
          ),
          const VelvetBadge(label: '4.8'),
          const VelvetListItem(title: 'Swedish Massage', subtitle: '60 min'),
          VelvetCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Service preview', style: AppTypography.display),
                const VelvetEmptyState(
                  message: 'Select a service from the menu to preview it here.',
                ),
                VelvetChip(
                  label: 'Massage',
                  selected: selected,
                  onSelected: (value) => setState(() => selected = value),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
