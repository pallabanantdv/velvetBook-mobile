import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icon_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../data/mock/site_data.dart';
import '../../../shared/widgets/velvet_components.dart';
import '../viewmodels/booking_selection.dart';

class SiteScaffold extends StatelessWidget {
  const SiteScaffold({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('VELVETBOOK', style: AppTypography.appBarBrand),
      actions: [
        IconButton(
          onPressed: () {},
          tooltip: 'Notifications',
          icon: const AppIcon(
            icon: AppIcons.notification,
            excludeSemantics: true,
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(right: 12),
          child: AppIcon(icon: AppIcons.profile, excludeSemantics: true),
        ),
      ],
    ),
    body: SafeArea(child: child),
  );
}

class DealsScreen extends StatefulWidget {
  const DealsScreen({super.key});
  @override
  State<DealsScreen> createState() => _DealsScreenState();
}

class _DealsScreenState extends State<DealsScreen> {
  bool packages = false;
  String category = 'All', query = '';
  @override
  Widget build(BuildContext context) {
    final deals = mockDeals
        .where(
          (d) =>
              (category == 'All' || d.category == category) &&
              '${d.title} ${d.store}'.toLowerCase().contains(
                query.toLowerCase(),
              ),
        )
        .toList();
    return SiteScaffold(
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          12,
          12,
          12,
          110 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          VelvetTabs(
            labels: const ['Single Deals', 'Packages'],
            selectedIndex: packages ? 1 : 0,
            onSelected: (i) => setState(() => packages = i == 1),
          ),
          const SizedBox(height: 12),
          VelvetTextField(
            label: 'Search services, salons, or spas...',
            search: true,
            onChanged: (v) => setState(() => query = v),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final value in [
                  'All',
                  'Hair',
                  'Massage',
                  'Facial',
                  'Nails',
                  'Spa',
                ])
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: VelvetChip(
                      label: value,
                      selected: category == value,
                      onSelected: (_) => setState(() => category = value),
                    ),
                  ),
              ],
            ),
          ),
          if (packages)
            const VelvetEmptyState(
              message: 'No packages available in this preview.',
            )
          else if (deals.isEmpty)
            const VelvetEmptyState(message: 'No matching deals')
          else
            LayoutBuilder(
              builder: (context, constraints) => GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: deals.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: constraints.maxWidth >= 600 ? 3 : 2,
                  mainAxisExtent: 300,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (context, i) {
                  final d = deals[i];
                  return VelvetCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(
                          child: Center(
                            child: AppIcon(
                              icon: AppIcons.imagePlaceholder,
                              size: AppIconTheme.emptyState,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                        Text(
                          d.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.label,
                        ),
                        Text(
                          d.store,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Text(
                          '★ 4.8  •  Melbourne',
                          style: TextStyle(fontSize: 11),
                        ),
                        Text(
                          '\$${d.price}   \$${d.original}',
                          style: const TextStyle(
                            color: AppColors.gold,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: VelvetButton(
                            label: 'Book Now',
                            onPressed: () =>
                                context.go('/specificorganizationbook/store-1'),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class NegotiationScreen extends StatefulWidget {
  const NegotiationScreen({super.key});
  @override
  State<NegotiationScreen> createState() => _NegotiationScreenState();
}

class _NegotiationScreenState extends State<NegotiationScreen> {
  int tab = 0;
  final controller = TextEditingController();
  final messages = <String>[
    'Hi! I’m interested in a haircut and beard styling.',
    'Our haircut starts from \$45 and beard styling from \$25.',
  ];
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SiteScaffold(
    child: ListView(
      padding: EdgeInsets.fromLTRB(
        12,
        12,
        12,
        110 + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        VelvetTabs(
          labels: const ['STORE', 'MESSAGES'],
          selectedIndex: tab,
          onSelected: (v) => setState(() => tab = v),
        ),
        const SizedBox(height: 12),
        if (tab == 0) ...[
          const Text('Barber Shops Near You', style: AppTypography.display),
          const SizedBox(height: 12),
          for (final name in mockBarbers)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: VelvetCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppTypography.label),
                    const Text('Haircut • Beard • Styling'),
                    const Text('Melbourne VIC  •  ★ 4.8  •  Open'),
                    VelvetButton(
                      label: 'BOOK ON MESSAGE',
                      onPressed: () => setState(() => tab = 1),
                    ),
                  ],
                ),
              ),
            ),
        ] else ...[
          const Text('Groom & Glow Barbers', style: AppTypography.display),
          const SizedBox(height: 12),
          for (final message in messages)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: VelvetCard(child: Text(message)),
            ),
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Type your message...',
            ),
          ),
          VelvetButton(
            label: 'Send',
            onPressed: () {
              final value = controller.text.trim();
              if (value.isNotEmpty) {
                setState(() => messages.add(value));
                controller.clear();
              }
            },
          ),
        ],
      ],
    ),
  );
}

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});
  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  int tab = 0, service = 0;
  @override
  Widget build(BuildContext context) => SiteScaffold(
    child: ListView(
      padding: EdgeInsets.fromLTRB(
        12,
        12,
        12,
        110 + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        VelvetTabs(
          labels: const ['SERVICE', 'RECEIPT', 'HISTORY'],
          selectedIndex: tab,
          onSelected: (v) => setState(() => tab = v),
        ),
        const SizedBox(height: 12),
        if (tab == 0) ...[
          const VelvetCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ongoing'),
                Text('Lomi Massage, Melbourne', style: AppTypography.display),
                Text(
                  'Swedish Massage • Deep Tissue Massage • Hot Stone Massage',
                ),
                Text('12 Ascot Vale Rd, Ascot Vale VIC 3032, Melbourne'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          VelvetTabs(
            labels: List.generate(5, (i) => 'Service - ${i + 1}'),
            selectedIndex: service,
            onSelected: (v) => setState(() => service = v),
          ),
          const SizedBox(height: 12),
          VelvetCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service == 0 ? 'Swedish Massage' : 'Service - ${service + 1}',
                  style: AppTypography.display,
                ),
                const Text('60 min  •  \$88'),
                const Divider(),
                const Text('Sony  •  Therapist  •  4.5'),
                const Divider(),
                const Text('May 22, 2026  •  11:00 AM'),
                const SizedBox(height: 8),
                VelvetButton(
                  label: 'Change',
                  secondary: true,
                  onPressed: () =>
                      context.go('/specificorganizationbook/store-1'),
                ),
              ],
            ),
          ),
        ] else if (tab == 1)
          const VelvetCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Payment Details', style: AppTypography.display),
                Text('Service Price  \$87'),
                Text('Taxes & fees  \$9'),
                Text('Total Paid  \$96'),
                Text('Paid  •  Visa •••• 4242'),
              ],
            ),
          )
        else
          const VelvetEmptyState(
            message: 'No booking history in this preview.',
          ),
      ],
    ),
  );
}

class OrganizationScreen extends StatefulWidget {
  const OrganizationScreen({super.key});
  @override
  State<OrganizationScreen> createState() => _OrganizationScreenState();
}

class _OrganizationScreenState extends State<OrganizationScreen> {
  int tab = 0;
  String category = serviceCategories.first;
  @override
  Widget build(BuildContext context) {
    final selection = context.watch<BookingSelection>();
    final services = mockServices.where((s) => s.category == category).toList();
    return SiteScaffold(
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          12,
          12,
          12,
          110 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          const VelvetCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 90,
                  child: Center(
                    child: AppIcon(
                      icon: AppIcons.imagePlaceholder,
                      size: AppIconTheme.emptyState,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                Text('Rao-sahab Spa', style: AppTypography.display),
                Text('New Delhi, India'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          VelvetTabs(
            labels: const ['Service', 'Product'],
            selectedIndex: tab,
            onSelected: (v) => setState(() => tab = v),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final item in serviceCategories)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: VelvetChip(
                      label: item,
                      selected: item == category,
                      onSelected: (_) => setState(() => category = item),
                    ),
                  ),
              ],
            ),
          ),
          if (tab == 1)
            const VelvetEmptyState(
              message: 'No products available in this preview.',
            )
          else if (services.isEmpty)
            const VelvetEmptyState(message: 'No services in this category.')
          else ...[
            Text(
              'Select Services  •  ${services.length} available',
              style: AppTypography.label,
            ),
            for (final item in services)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: VelvetCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name, style: AppTypography.label),
                            Text('\$${item.price}  •  ${item.minutes} min'),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip:
                            '${selection.contains(item) ? 'Remove' : 'Select'} ${item.name}',
                        onPressed: () =>
                            context.read<BookingSelection>().toggle(item),
                        icon: AppIcon(
                          icon: selection.contains(item)
                              ? AppIcons.selected
                              : AppIcons.add,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
          const SizedBox(height: 16),
          Text(
            '${selection.items.length} selected',
            style: AppTypography.label,
          ),
          VelvetButton(
            label: 'Next',
            onPressed: selection.items.isEmpty
                ? null
                : () => context.push('/booking'),
          ),
          const Text('Customer Reviews', style: AppTypography.display),
          const Text('4.2  •  1 review'),
          const Text('Amazing experience. The ambiance was so relaxing.'),
        ],
      ),
    );
  }
}
