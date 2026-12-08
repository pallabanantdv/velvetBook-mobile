class HomeProvider {
  const HomeProvider(
    this.id,
    this.name,
    this.address,
    this.category,
    this.suburb,
    this.nationality,
    this.language,
    this.price,
    this.rating,
  );
  final String id;
  final String name;
  final String address;
  final String category;
  final String suburb;
  final String nationality;
  final String language;
  final int price;
  final double rating;
  int get discountPercent => switch (id) {
    'satyam' => 20,
    'lori' => 10,
    'glow' => 15,
    _ => 5,
  };
}

const homeProviders = [
  HomeProvider(
    'satyam',
    'Satyam Kumar',
    '42 Mount Alexander Rd, Ascot Vale',
    'Barber',
    'Ascot Vale',
    'Indian',
    'English',
    45,
    4.8,
  ),
  HomeProvider(
    'lori',
    'Lori Massage Parlour',
    '18 Puckle St, Moonee Ponds',
    'Massage',
    'Moonee Ponds',
    'Thai',
    'Thai',
    80,
    4.7,
  ),
  HomeProvider(
    'glow',
    'Glow Studio',
    '25 Hall St, Moonee Ponds',
    'Salon',
    'Moonee Ponds',
    'Aussie',
    'English',
    55,
    4.9,
  ),
  HomeProvider(
    'nail',
    'Nail Art Lounge',
    '3 Errol St, North Melbourne',
    'Nails',
    'North Melbourne',
    'Vietnamese',
    'Vietnamese',
    35,
    4.6,
  ),
];
const homeSuburbs = [
  'Ascot Vale',
  'Moonee Ponds',
  'CBD',
  'Box Hill',
  'South Yarra',
  'Richmond',
  'Southbank',
  'Carlton',
  'St Kilda',
  'Footscray',
  'Docklands',
];
const homeNationalities = [
  'Aussie',
  'Vietnamese',
  'Chinese',
  'Thai',
  'Indian',
  'Korean',
  'Japanese',
  'Philippines',
  'Mix',
  'Indonesian',
  'Malaysian',
];
