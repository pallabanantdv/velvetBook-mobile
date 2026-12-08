import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icon_theme.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../data/mock/home_data.dart';
import '../../../shared/widgets/velvet_components.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String query = '';
  String? category;
  String? suburb;
  String? nationality;
  String? language;
  String price = 'Any Price';
  String sort = 'Most Popular';
  final saved = <String>{};
  int slide = 0;
  static const categories = [
    'Barber',
    'Salon',
    'Spa',
    'Massage',
    'Tattoo',
    'Nails',
    'More',
  ];
  static const icons = [
    AppIcons.barber,
    AppIcons.salon,
    AppIcons.wellness,
    AppIcons.massage,
    AppIcons.nails,
    AppIcons.massage,
    AppIcons.more,
  ];
  static const headlines = [
    'Relax. Refresh.\nRejuvenate.',
    'Feel Better.\nLive Better.',
    'Recharge.\nRestore.',
  ];
  static const descriptions = [
    'Discover the best wellness & beauty services near you.',
    'Premium spa and massage experiences near you.',
    'Book trusted wellness experts instantly.',
  ];

  @override
  Widget build(BuildContext context) {
    final providers = homeProviders
        .where(
          (p) =>
              (category == null ||
                  category == 'More' ||
                  p.category == category) &&
              (suburb == null || p.suburb == suburb) &&
              (nationality == null || p.nationality == nationality) &&
              (language == null || p.language == language) &&
              (price == 'Any Price' ||
                  (price == r'Under $50' ? p.price < 50 : p.price >= 50)) &&
              ('${p.name} ${p.address}'.toLowerCase().contains(
                query.toLowerCase(),
              )),
        )
        .toList();
    switch (sort) {
      case 'Price: Low to High':
        providers.sort((a, b) => a.price.compareTo(b.price));
      case 'Price: High to Low':
        providers.sort((a, b) => b.price.compareTo(a.price));
      case 'Highest Rated':
        providers.sort((a, b) => b.rating.compareTo(a.rating));
      case 'Biggest Discount':
        providers.sort(
          (a, b) => b.discountPercent.compareTo(a.discountPercent),
        );
    }
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  children: [
                    _header(),
                    _search(),
                    const SizedBox(height: 16),
                    _categories(),
                    const SizedBox(height: 8),
                    _hero(),
                    const SizedBox(height: 8),
                    _featured(),
                    _sectionTitle('Trending Nearby'),
                    _providers(providers),
                    _choices(
                      'Suburbs',
                      homeSuburbs,
                      suburb,
                      (value) => setState(
                        () => suburb = value == suburb ? null : value,
                      ),
                    ),
                    _providers(providers),
                    _choices(
                      'Nationality',
                      homeNationalities,
                      nationality,
                      (value) => setState(
                        () => nationality = value == nationality ? null : value,
                      ),
                    ),
                    _providers(providers),
                    SizedBox(
                      height: 110 + MediaQuery.paddingOf(context).bottom,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 72),
    child: Row(
      children: [
        const SizedBox(width: 8),
        const AppIcon(
          icon: AppIcons.wellness,
          color: AppColors.gold,
          size: 40,
          excludeSemantics: true,
        ),
        const SizedBox(width: 8),
        const Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('VELVETBOOK', style: AppTypography.brand),
              Text(
                'BEAUTY  •  WELLNESS  •  YOURS',
                style: TextStyle(
                  fontSize: 7,
                  letterSpacing: 1.3,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        VelvetIconButton(
          icon: AppIcons.notification,
          label: 'Notifications',
          onPressed: _unavailable,
        ),
        VelvetIconButton(
          icon: AppIcons.profile,
          label: 'Profile',
          onPressed: _unavailable,
        ),
      ],
    ),
  );

  Widget _search() => Row(
    children: [
      Expanded(
        child: VelvetTextField(
          label: 'Search services, salons, spas...',
          search: true,
          onChanged: (value) => setState(() => query = value),
        ),
      ),
      VelvetIconButton(
        icon: AppIcons.filter,
        label: 'Open filters',
        onPressed: _filters,
      ),
    ],
  );

  Widget _categories() => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: [
        for (var i = 0; i < categories.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: InkWell(
              onTap: () => setState(
                () =>
                    category = category == categories[i] ? null : categories[i],
              ),
              borderRadius: AppRadius.pill,
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: category == categories[i]
                          ? AppColors.primary
                          : AppColors.surface,
                      border: Border.all(color: AppColors.gold),
                    ),
                    child: AppIcon(
                      icon: icons[i],
                      size: AppIconTheme.inline,
                      color: category == categories[i]
                          ? AppColors.surface
                          : AppColors.primary,
                    ),
                  ),
                  Text(
                    categories[i],
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    ),
  );

  Widget _hero() => SizedBox(
    height: MediaQuery.textScalerOf(context).scale(400) - 120,
    child: PageView.builder(
      itemCount: headlines.length,
      onPageChanged: (value) => setState(() => slide = value),
      itemBuilder: (_, index) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surfaceHover,
          borderRadius: AppRadius.card,
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(headlines[index], style: AppTypography.display),
            const SizedBox(height: 10),
            SizedBox(
              width: 200,
              child: Text(
                descriptions[index],
                style: const TextStyle(fontSize: 12, color: AppColors.primary),
              ),
            ),
            const Spacer(),
            Text(
              List.generate(
                headlines.length,
                (i) => i == slide ? '● ' : '○ ',
              ).join(),
              style: const TextStyle(fontSize: 9, color: AppColors.primary),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _featured() => VelvetCard(
    child: Column(
      children: [
        Row(
          children: [
            AppIcon(
              icon: AppIcons.services,
              color: AppColors.primary,
              excludeSemantics: true,
            ),
            SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Urban Massage Studio', style: AppTypography.label),
                  Text(
                    'Mumbai, India',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 4,
          runSpacing: 4,
          children: [
            VelvetButton(
              label: 'Services',
              secondary: true,
              onPressed: () => context.go('/specificorganizationbook/store-1'),
            ),
            VelvetButton(
              label: 'Store Tour',
              secondary: true,
              onPressed: _unavailable,
            ),
            VelvetButton(
              label: 'Book Now',
              onPressed: () => context.go('/specificorganizationbook/store-1'),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      children: [
        const AppIcon(
          icon: AppIcons.featured,
          color: AppColors.gold,
          size: AppIconTheme.inline,
          excludeSemantics: true,
        ),
        Text(title, style: AppTypography.sectionTitle),
        TextButton(onPressed: _unavailable, child: const Text('View more  →')),
      ],
    ),
  );

  Widget _providers(List<HomeProvider> providers) {
    if (providers.isEmpty) {
      return const VelvetEmptyState(message: 'No matching providers');
    }
    return SizedBox(
      height: MediaQuery.textScalerOf(context).scale(180) + 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: providers.length,
        separatorBuilder: (_, index) => const SizedBox(width: 12),
        itemBuilder: (_, index) {
          final p = providers[index];
          return SizedBox(
            width: 170,
            child: VelvetCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceHover,
                        borderRadius: AppRadius.control,
                      ),
                      child: const AppIcon(
                        icon: AppIcons.imagePlaceholder,
                        color: AppColors.textMuted,
                        size: 40,
                        excludeSemantics: true,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    p.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.label,
                  ),
                  Text(
                    p.address,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: VelvetButton(
                          label: 'Book Now',
                          onPressed: () =>
                              context.go('/specificorganizationbook/store-1'),
                        ),
                      ),
                      VelvetIconButton(
                        icon: saved.contains(p.id)
                            ? AppIcons.selected
                            : AppIcons.bookmark,
                        label: 'Save ${p.name}',
                        onPressed: () => setState(() {
                          if (!saved.add(p.id)) saved.remove(p.id);
                        }),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () =>
                        context.push('/extendedspecificorganization/store-1'),
                    child: const Text('Direction'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _choices(
    String title,
    List<String> values,
    String? selected,
    ValueChanged<String> onSelected,
  ) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Text('$title  ', style: AppTypography.label),
          for (final value in values)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: VelvetChip(
                label: value,
                selected: selected == value,
                onSelected: (_) => onSelected(value),
              ),
            ),
        ],
      ),
    ),
  );

  void _filters() {
    var draftSuburb = suburb;
    var draftNationality = nationality;
    var draftLanguage = language;
    var draftPrice = price;
    var draftSort = sort;
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) {
          Widget selector(
            String label,
            String value,
            List<String> values,
            ValueChanged<String> onChanged,
          ) => DropdownButtonFormField<String>(
            initialValue: value,
            isExpanded: true,
            decoration: InputDecoration(labelText: label),
            items: values
                .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                .toList(),
            onChanged: (value) {
              if (value != null) setSheetState(() => onChanged(value));
            },
          );
          return SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('Filters', style: AppTypography.display),
                    selector('Suburbs', draftSuburb ?? 'All Suburbs', [
                      'All Suburbs',
                      ...homeSuburbs,
                    ], (v) => draftSuburb = v == 'All Suburbs' ? null : v),
                    selector(
                      'Languages',
                      draftLanguage ?? 'All Languages',
                      const ['All Languages', 'English', 'Thai', 'Vietnamese'],
                      (v) => draftLanguage = v == 'All Languages' ? null : v,
                    ),
                    selector('Price', draftPrice, const [
                      'Any Price',
                      r'Under $50',
                      r'$50 & above',
                    ], (v) => draftPrice = v),
                    selector(
                      'Nationalities',
                      draftNationality ?? 'All Nationalities',
                      ['All Nationalities', ...homeNationalities],
                      (v) => draftNationality = v == 'All Nationalities'
                          ? null
                          : v,
                    ),
                    selector('Sort by', draftSort, const [
                      'Most Popular',
                      'Price: Low to High',
                      'Price: High to Low',
                      'Biggest Discount',
                      'Highest Rated',
                    ], (v) => draftSort = v),
                    VelvetButton(
                      label: 'Reset Filters',
                      secondary: true,
                      onPressed: () => setSheetState(() {
                        draftSuburb = null;
                        draftNationality = null;
                        draftLanguage = null;
                        draftPrice = 'Any Price';
                        draftSort = 'Most Popular';
                      }),
                    ),
                    VelvetButton(
                      label: 'Apply',
                      onPressed: () {
                        setState(() {
                          suburb = draftSuburb;
                          nationality = draftNationality;
                          language = draftLanguage;
                          price = draftPrice;
                          sort = draftSort;
                        });
                        Navigator.pop(sheetContext);
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _unavailable() => ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('This destination is not available in this preview.'),
    ),
  );
}
