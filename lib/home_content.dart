import 'package:material_ui/material_ui.dart';

const plum = Color(0xFF2B1943);
const violet = Color(0xFF613FA8);
const muted = Color(0xFF675E72);
const paper = Color(0xFFFBF9FD);
const line = Color(0xFFEAE3ED);

class Service {
  const Service(this.name, this.icon, this.artwork, this.description);

  final String name;
  final IconData icon;
  final String artwork;
  final String description;
}

const servicePages = [
  [
    Service(
      'Food',
      Icons.restaurant_rounded,
      'food',
      'Find a meal from a neighborhood kitchen.',
    ),
    Service(
      'Rides',
      Icons.local_taxi_rounded,
      'rides',
      'See local options for getting around Phnom Penh.',
    ),
    Service(
      'Mart',
      Icons.shopping_basket_rounded,
      'mart',
      'Browse groceries and fresh market finds.',
    ),
    Service(
      'Delivery',
      Icons.inventory_2_rounded,
      'delivery',
      'Explore same-day parcel delivery.',
    ),
    Service(
      'Tuk-tuk',
      Icons.electric_rickshaw_rounded,
      'tuk-tuk',
      'Take a three-wheeled ride around the city.',
    ),
    Service(
      'Reserve',
      Icons.calendar_month_rounded,
      'reserve',
      'Plan a ride ahead of time.',
    ),
    Service(
      'Coffee',
      Icons.local_cafe_rounded,
      'coffee',
      'Find an iced coffee or a sweet pick-me-up.',
    ),
    Service(
      'All services',
      Icons.grid_view_rounded,
      'all-services',
      'Browse every Morrow service.',
    ),
  ],
  [
    Service(
      'Shops',
      Icons.storefront_rounded,
      'shops',
      'Discover independent shops and small makers.',
    ),
    Service(
      'Gifts',
      Icons.redeem_rounded,
      'gifts',
      'Find flowers and small gifts for special occasions.',
    ),
    Service(
      'Airport',
      Icons.flight_takeoff_rounded,
      'airport',
      'Plan your journey to the airport.',
    ),
    Service(
      'Deals',
      Icons.local_offer_rounded,
      'deals',
      'See what is available for less nearby.',
    ),
    Service(
      'Bike',
      Icons.two_wheeler_rounded,
      'bike',
      'Explore motorbike rides for short trips around the city.',
    ),
    Service(
      'Car',
      Icons.directions_car_rounded,
      'car',
      'See private car options for trips across town.',
    ),
    Service(
      'Pickup',
      Icons.shopping_bag_rounded,
      'pickup',
      'Find meals you can collect from neighborhood kitchens.',
    ),
    Service(
      'Rewards',
      Icons.stars_rounded,
      'rewards',
      'Browse member offers from local shops and restaurants.',
    ),
  ],
];

class Promotion {
  const Promotion(
    this.section,
    this.caption,
    this.category,
    this.title,
    this.action,
    this.image,
    this.color,
    this.description,
  );

  final String section;
  final String caption;
  final String category;
  final String title;
  final String action;
  final String image;
  final Color color;
  final String description;
}

const promotions = [
  Promotion(
    'Lunch offers',
    'Lunch deals from neighborhood kitchens',
    'THE LUNCH EDIT',
    'Big bites,\nsmall prices.',
    'Explore lunch',
    'burger',
    Color(0xFF321C4A),
    'Discover lunch deals from local kitchens, from grilled chicken rice bowls to burgers and pizza.',
  ),
  Promotion(
    'Book a ride',
    'Find a ride around Phnom Penh',
    'GET AROUND',
    'The city is\nyours to ride.',
    'Explore rides',
    'tuk-tuk',
    Color(0xFF18524C),
    'Explore tuk-tuk rides and advance reservations around Phnom Penh.',
  ),
  Promotion(
    'Shop nearby',
    'Fresh produce from the local market',
    'FRESH FROM THE MARKET',
    'Good things\nin your basket.',
    'Explore the mart',
    'market',
    Color(0xFF723E27),
    'Browse colorful produce and everyday groceries from nearby markets.',
  ),
];

class Discovery {
  const Discovery(
    this.name,
    this.category,
    this.image,
    this.rating,
    this.distance,
    this.offer,
    this.imageHeight,
  );

  final String name;
  final String category;
  final String image;
  final String rating;
  final String distance;
  final String offer;
  final double imageHeight;
}

const discoveries = [
  Discovery(
    'Basil & Rice',
    'Khmer kitchen',
    'rice',
    '4.8',
    '1.2 km',
    '20% off',
    142,
  ),
  Discovery(
    'Sunday Coffee',
    'Coffee & desserts',
    'latte',
    '4.9',
    '0.8 km',
    'Popular nearby',
    174,
  ),
  Discovery(
    'Pepper & Noodle',
    'Khmer kitchen',
    'noodles',
    '4.8',
    '2.1 km',
    'Lunch deal',
    174,
  ),
  Discovery(
    'Bouquet Studio',
    'Flowers & gifts',
    'flowers',
    '4.7',
    '2.4 km',
    'From 24,000 KHR',
    142,
  ),
  Discovery(
    'Red Oven Pizza',
    'Pizza & sides',
    'pizza',
    '4.7',
    '3.1 km',
    'Free delivery',
    142,
  ),
  Discovery(
    'Banana Leaf Kitchen',
    'Khmer desserts',
    'banana',
    '4.9',
    '1.9 km',
    'Local favorite',
    174,
  ),
  Discovery(
    'Orchard Tea Bar',
    'Tea & refreshments',
    'tea',
    '4.6',
    '1.5 km',
    '15% off',
    174,
  ),
  Discovery(
    'Clay & Cotton',
    'Home goods',
    'ceramics',
    '4.9',
    '2.7 km',
    'Local maker',
    142,
  ),
  Discovery(
    'Little Glaze',
    'Bakery',
    'doughnuts',
    '4.8',
    '2.2 km',
    'New nearby',
    142,
  ),
  Discovery(
    'Central Market Pantry',
    'Groceries & produce',
    'market',
    '4.8',
    '3.4 km',
    'Fresh picks',
    174,
  ),
  Discovery(
    'Side Street Burgers',
    'Burgers & fries',
    'burger',
    '4.6',
    '2.6 km',
    'Combo deal',
    174,
  ),
  Discovery(
    'Riverside Tuk-tuk',
    'Local rides',
    'tuk-tuk',
    '4.8',
    '3.0 km',
    'Reserve ahead',
    142,
  ),
  Discovery(
    'Garden Bowl',
    'Rice bowls',
    'rice',
    '4.7',
    '2.8 km',
    'Free delivery',
    142,
  ),
  Discovery(
    'Sips at the Market',
    'Fruit drinks',
    'tea',
    '4.8',
    '1.9 km',
    '15% off',
    174,
  ),
  Discovery(
    'Lotus Lane',
    'Flowers & gifts',
    'flowers',
    '4.7',
    '3.2 km',
    'Market pick',
    169,
  ),
  Discovery(
    'Kampot Bowl',
    'Noodles & soups',
    'noodles',
    '4.9',
    '2.6 km',
    'Lunch deal',
    142,
  ),
  Discovery(
    'Charcoal Corner',
    'Grilled skewers',
    'skewers',
    '4.8',
    '3.2 km',
    'Dinner deal',
    176,
  ),
  Discovery(
    'Golden Crunch',
    'Fried chicken',
    'chicken',
    '4.7',
    '2.7 km',
    '15% off',
    142,
  ),
  Discovery(
    'Butter Lane',
    'Bakery',
    'croissants',
    '4.9',
    '2.3 km',
    'Local favorite',
    145,
  ),
  Discovery(
    'First Pour',
    'Coffee & tea',
    'black-coffee',
    '4.7',
    '1.1 km',
    'Morning special',
    171,
  ),
  Discovery(
    'Green Mango Table',
    'Salads & snacks',
    'mango-salad',
    '4.8',
    '3.4 km',
    '10% off',
    173,
  ),
  Discovery(
    'Avenue Grocer',
    'Groceries & produce',
    'grocer',
    '4.8',
    '2.9 km',
    'Fresh picks',
    138,
  ),
  Discovery(
    'Chili Dumpling House',
    'Dumplings',
    'dumplings',
    '4.9',
    '3.8 km',
    'Combo deal',
    149,
  ),
  Discovery(
    'Fruit Cart',
    'Fruit & refreshments',
    'dragonfruit',
    '4.6',
    '2.0 km',
    'Market pick',
    175,
  ),
  Discovery(
    'Amok & Co.',
    'Khmer kitchen',
    'amok',
    '4.9',
    '3.6 km',
    'Lunch deal',
    168,
  ),
  Discovery(
    'Coconut House',
    'Tea & sweets',
    'coconut-drinks',
    '4.6',
    '2.4 km',
    '20% off',
    148,
  ),
  Discovery(
    'Woven Room',
    'Home goods',
    'rattan',
    '4.8',
    '4.0 km',
    'Local maker',
    140,
  ),
  Discovery(
    'Roll & Dip',
    'Spring rolls',
    'spring-rolls',
    '4.7',
    '2.5 km',
    'Free delivery',
    173,
  ),
];
