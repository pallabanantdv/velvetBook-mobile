class MockService {
  const MockService(this.name, this.price, this.minutes, this.category);
  final String name;
  final int price;
  final int minutes;
  final String category;
}

const mockServices = [
  MockService('Swedish Massage', 99, 60, 'Massage Therapy'),
  MockService('Deep Tissue Massage', 119, 75, 'Massage Therapy'),
  MockService('Hot Stone Massage', 129, 90, 'Massage Therapy'),
  MockService('Prenatal Massage', 109, 60, 'Massage Therapy'),
  MockService('Aromatherapy Massage', 99, 60, 'Massage Therapy'),
  MockService('Couples Massage', 189, 90, 'Massage Therapy'),
  MockService('Lymphatic Drainage', 99, 60, 'Massage Therapy'),
  MockService('Reflexology', 79, 45, 'Massage Therapy'),
  MockService('Indian Head Massage', 69, 30, 'Massage Therapy'),
  MockService('Classic Manicure', 45, 45, 'Nail Care'),
  MockService('Hydrating Facial', 89, 60, 'Facials & Skincare'),
  MockService('Haircut & Style', 65, 45, 'Hair Services'),
];

class MockDeal {
  const MockDeal(
    this.title,
    this.store,
    this.category,
    this.price,
    this.original,
  );
  final String title, store, category;
  final int price, original;
}

const mockDeals = [
  MockDeal("Men's Haircut", 'Sharp Cutz Barbers', 'Hair', 18, 30),
  MockDeal(
    'Deep Tissue Massage',
    'Serenity Massage Studio',
    'Massage',
    72,
    124,
  ),
  MockDeal('Deep Cleansing Facial', 'Glow Skin Clinic', 'Facial', 55, 100),
  MockDeal('Body Scrub & Wrap', 'Oasis Day Spa', 'Spa', 95, 161),
  MockDeal('Acrylic Full Set', 'Polished Nails Studio', 'Nails', 42, 58),
];

const mockBarbers = [
  'Groom & Glow Barbers',
  'The Fade Studio',
  'Kingsman Barbershop',
  'Urban Edge Barbers',
];
const serviceCategories = [
  'Massage Therapy',
  'Nail Care',
  'Facials & Skincare',
  'Hair Services',
  'Makeup & Brows',
  'Waxing & Body Care',
  'Pamper Packages',
  'Wellness',
  'Add-ons',
];
