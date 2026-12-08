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
import 'site_screens.dart';

class OrganizationDetailScreen extends StatelessWidget {
  const OrganizationDetailScreen({super.key});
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
        const VelvetCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 100,
                child: Center(
                  child: AppIcon(
                    icon: AppIcons.imagePlaceholder,
                    size: AppIconTheme.emptyState,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
              Text('Glamour Salon', style: AppTypography.display),
              Text('Online'),
            ],
          ),
        ),
        VelvetButton(
          label: 'Book Now',
          onPressed: () => context.go('/specificorganizationbook/store-1'),
        ),
        const Text('Services', style: AppTypography.display),
        for (final item in mockServices)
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
                        Text('\$${item.price} • ${item.minutes} min'),
                      ],
                    ),
                  ),
                  if (item.name == 'Swedish Massage')
                    VelvetButton(
                      label: 'View',
                      secondary: true,
                      onPressed: () => context.push('/specificservice/m1'),
                    ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 16),
        const Text('Staff', style: AppTypography.display),
        for (final name in ['Sony', 'Jesai', 'Sami', 'Samar'])
          ListTile(
            title: Text(name),
            subtitle: const Text('5 Years Experience'),
            trailing: name == 'Sony'
                ? const AppIcon(
                    icon: AppIcons.chevronRight,
                    excludeSemantics: true,
                  )
                : null,
            onTap: name == 'Sony'
                ? () => context.push('/specificexpert/e1')
                : null,
          ),
        const Text('Reviews', style: AppTypography.display),
        const VelvetCard(
          child: Text(
            'Daniel K. • Amazing experience. The ambiance was so relaxing.',
          ),
        ),
      ],
    ),
  );
}

class ServiceDetailScreen extends StatefulWidget {
  const ServiceDetailScreen({super.key});
  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  String expert = 'Georgina Kate';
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
        const VelvetCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Lomi Massage • Open Now'),
              SizedBox(height: 12),
              Text('Manicure', style: AppTypography.display),
              Text('4.8 (119 Reviews) • Duration: 45 mins'),
              Text(
                'A professional manicure to keep your nails healthy and polished.',
              ),
              Text('\$80', style: AppTypography.display),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('Select Experts', style: AppTypography.display),
        for (final name in [
          'Georgina Kate',
          'Sophia Brown',
          'Olivia Martinez',
          'Georgina Kate More',
        ])
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: VelvetCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name, style: AppTypography.label),
                        const Text('Nail artist • ★ 4.9'),
                      ],
                    ),
                  ),
                  VelvetButton(
                    label: expert == name ? 'Selected' : 'Select',
                    secondary: expert != name,
                    onPressed: () => setState(() => expert = name),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 12),
        VelvetButton(
          label: 'Book Now',
          onPressed: () => context.push('/booking'),
        ),
        const SizedBox(height: 12),
        const Text('Suggested Services', style: AppTypography.display),
        for (final service in mockServices.take(4))
          ListTile(
            title: Text(service.name),
            subtitle: Text('\$${service.price} • ${service.minutes} min'),
          ),
      ],
    ),
  );
}

class ExpertDetailScreen extends StatelessWidget {
  const ExpertDetailScreen({super.key});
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
        const VelvetCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 100,
                child: Center(
                  child: AppIcon(
                    icon: AppIcons.personPlaceholder,
                    size: 64,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
              Text('Georgina Kate', style: AppTypography.display),
              Text('Certified Hairdresser • 4.8 • 119 Reviews'),
              Text('10 Years Experience'),
              Text(
                'Specializes in precision haircuts, styling and personalized hair care.',
              ),
            ],
          ),
        ),
        VelvetButton(
          label: 'Book Now',
          onPressed: () => context.push('/booking'),
        ),
        VelvetButton(
          label: 'Message Now',
          secondary: true,
          onPressed: () => context.push('/specificexpertmessage/e1'),
        ),
        const Text('Tags', style: AppTypography.display),
        const Wrap(
          spacing: 6,
          children: [
            Chip(label: Text('Hair Cut')),
            Chip(label: Text('Free Styling')),
            Chip(label: Text('Blow Dry')),
            Chip(label: Text('Hair Spa')),
          ],
        ),
        const Text('Reviews (119)', style: AppTypography.display),
        const VelvetCard(
          child: Text('Sarah M. • 5.0\nAbsolutely amazing experience!'),
        ),
        const SizedBox(height: 12),
        const Text('Certification', style: AppTypography.display),
        const Text('Certified in Hair Cutting & Styling'),
        const SizedBox(height: 12),
        const Text('Hobbies', style: AppTypography.display),
        const Text('Creative Styling • Fashion Photography • Traveling'),
      ],
    ),
  );
}

class ExpertMessageScreen extends StatefulWidget {
  const ExpertMessageScreen({super.key});
  @override
  State<ExpertMessageScreen> createState() => _ExpertMessageScreenState();
}

class _ExpertMessageScreenState extends State<ExpertMessageScreen> {
  final controller = TextEditingController();
  final messages = <String>[
    'Hello! Can I get service?',
    'Manicure, Haircut & Shaving',
    'Sure. What are you after?',
    'OK! I will add services & book you now :)',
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
        const VelvetCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Georgina Kate', style: AppTypography.display),
              Text('Certified Hairdresser • 4.8 (119 Reviews)'),
              Text('10 Years Exp • Online'),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text('Today', style: AppTypography.label),
        for (final message in messages)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: VelvetCard(child: Text(message)),
          ),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Message'),
        ),
        VelvetButton(
          label: 'Send',
          onPressed: () {
            final text = controller.text.trim();
            if (text.isNotEmpty) {
              setState(() => messages.add(text));
              controller.clear();
            }
          },
        ),
        const SizedBox(height: 12),
        const Text('Menu', style: AppTypography.display),
        for (final item in mockServices.take(4))
          ListTile(title: Text(item.name), subtitle: Text('\$${item.price}')),
        VelvetButton(
          label: 'Book Now',
          onPressed: () => context.push('/booking'),
        ),
      ],
    ),
  );
}

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final selection = context.watch<BookingSelection>();
    return SiteScaffold(
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          12,
          12,
          12,
          110 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          const Text(
            '1 Service    2 Staff    3 Date & Time    4 Payment',
            style: AppTypography.label,
          ),
          const SizedBox(height: 12),
          const VelvetCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Lomi Massage', style: AppTypography.display),
                Text('Haircut • Beard • Styling'),
                Text('Ascot Vale, Melbourne'),
                Text('Flexible Booking • Secure & Private'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          VelvetCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Your Cart', style: AppTypography.display),
                if (selection.items.isEmpty)
                  const Text('No services selected yet')
                else
                  for (final item in selection.items)
                    Text('${item.name} • \$${item.price}'),
                const SizedBox(height: 8),
                const Text(
                  'Staff, date and payment steps have not been verified.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text('Add Services', style: AppTypography.display),
          for (final item in mockServices)
            ListTile(
              title: Text(item.name),
              subtitle: Text('\$${item.price} • ${item.minutes} min'),
              trailing: IconButton(
                tooltip:
                    '${selection.contains(item) ? 'Remove' : 'Select'} ${item.name}',
                icon: AppIcon(
                  icon: selection.contains(item)
                      ? AppIcons.selected
                      : AppIcons.add,
                ),
                onPressed: () => context.read<BookingSelection>().toggle(item),
              ),
            ),
        ],
      ),
    );
  }
}
