class Item {
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  Item({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
}

class Restaurant {
  String id;
  String name;
  String address;
  String attributes;
  String imageUrl;
  String imageCredits;
  double distance;
  double rating;
  List<Item> items;

  Restaurant(
    this.id,
    this.name,
    this.address,
    this.attributes,
    this.imageUrl,
    this.imageCredits,
    this.distance,
    this.rating,
    this.items,
  );

  String getRatingAndDistance() {
    return '''Rating: ${rating.toStringAsFixed(1)} ★ | Distance: ${distance.toStringAsFixed(1)} miles''';
  }
}

List<Restaurant> restaurants = [
  Restaurant(
    '0',
    'Navat',
    'Dostyk Ave 48, Almaty',
    'Kazakh, Traditional, Tea Culture',
    'assets/restaurants/navat.jpg',
    'Local Asset',
    1.2,
    4.9,
    [
      Item(
        name: 'Beshbarmak Classic',
        description: 'Traditional Kazakh dish with hand-rolled dough and tender meat.',
        price: 4500.0,
        imageUrl: 'assets/restaurants/beshbarmak.jpg',
      ),
      Item(
        name: 'Fresh Baursaks',
        description: 'Golden, airy fried dough spheres served warm.',
        price: 1200.0,
        imageUrl: 'assets/restaurants/baursak.jpg',
      ),
      Item(
        name: 'Kuyrdak',
        description: 'Traditional roast of meat and offal with potatoes.',
        price: 3200.0,
        imageUrl: 'assets/restaurants/kuyrdak.jpg',
      ),
    ],
  ),
  Restaurant(
    '1',
    'Lanzhou',
    'Abay Ave 10, Almaty',
    'Noodles, Asian, Fast Casual',
    'assets/restaurants/lanzhou.jpg',
    'Local Asset',
    0.5,
    4.7,
    [
      Item(
        name: 'Signature Lanzhou Ramen',
        description: 'Hand-pulled noodles in clear beef broth.',
        price: 2100.0,
        imageUrl: 'assets/restaurants/ramen.jpg',
      ),
      Item(
        name: 'Spicy Beef Noodles',
        description: 'Thick hand-stretched noodles with braised beef.',
        price: 2400.0,
        imageUrl: 'assets/restaurants/spicy_noodles.jpg',
      ),
    ],
  ),
  Restaurant(
    '2',
    'Bahandi Burger',
    'Turan Ave 24, Astana',
    'Burgers, Local Chain, Street Food',
    'assets/restaurants/bahandi.jpg',
    'Local Asset',
    2.3,
    4.5,
    [
      Item(
        name: 'Classic Bahandi Burger',
        description: 'Juicy beef patty with local farm vegetables.',
        price: 1850.0,
        imageUrl: 'assets/restaurants/burger.jpg',
      ),
      Item(
        name: 'Ayran 0.5L',
        description: 'Traditional refreshing yogurt drink.',
        price: 450.0,
        imageUrl: 'assets/restaurants/ayran.jpg',
      ),
    ],
  ),
  Restaurant(
    '3',
    'Qazaq Gourmet',
    'Mangilik El 28, Astana',
    'Fine Dining, Modern Kazakh, Wine',
    'assets/restaurants/qazaq_gourmet.jpg',
    'Local Asset',
    3.1,
    5.0,
    [
      Item(
        name: 'Modern Shuzhyk',
        description: 'Traditional horse meat sausage with berry reduction.',
        price: 5800.0,
        imageUrl: 'assets/restaurants/shuzhyk.jpg',
      ),
      Item(
        name: 'Saffron Tea Pot',
        description: 'Aromatic tea blend with local herbs and saffron.',
        price: 2500.0,
        imageUrl: 'assets/restaurants/tea.jpg',
      ),
    ],
  ),
];