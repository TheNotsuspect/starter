class Post {
  String id;
  String profileImageUrl;
  String comment;
  String timestamp;

  Post(
    this.id,
    this.profileImageUrl,
    this.comment,
    this.timestamp,
  );
}

List<Post> posts = [
  Post(
    '1',
    'assets/profile_pics/person_cesare.jpeg',
    'Traditional Beshbarmak made with fresh horse meat and handmade dough. The broth is incredibly rich.',
    '10',
  ),
  Post(
    '2',
    'assets/profile_pics/person_stef.jpeg',
    'Just had the most authentic hand-pulled Lanzhou noodles on Abay Avenue. The spice level is perfect.',
    '20',
  ),
  Post(
    '3',
    'assets/profile_pics/person_crispy.png',
    'Nothing beats hot, golden Baursaks served with fresh mountain honey and kaymak.',
    '30',
  ),
  Post(
    '4',
    'assets/profile_pics/person_joe.jpeg',
    'Searching for the best cold Ayran in the city to pair with my spicy dinner. Any recommendations?',
    '40',
  ),
  Post(
    '5',
    'assets/profile_pics/person_katz.jpeg',
    'Tried the modern Shuzhyk today. I love how traditional flavors are being reinvented in fine dining.',
    '50',
  ),
  Post(
    '6',
    'assets/profile_pics/person_kevin.jpeg',
    'Grilled T-bone steak, seasoned only with sea salt and black pepper. Simple and perfect.',
    '60',
  ),
  Post(
    '7',
    'assets/profile_pics/person_sandra.jpeg',
    'Starting the morning with a refreshing green smoothie and some dried fruits from the Green Bazaar.',
    '70',
  ),
  Post(
    '8',
    'assets/profile_pics/person_manda.png',
    'Planning a food tour this weekend. Is it going to be Plov at Navat or high-end cuisine at Qazaq Gourmet?',
    '80',
  ),
  Post(
    '9',
    'assets/profile_pics/person_ray.jpeg',
    'Homemade Kuyrdak with tender liver and potatoes. It smells amazing in my kitchen right now!',
    '90',
  ),
  Post(
    '10',
    'assets/profile_pics/person_tiffani.jpeg',
    'Late dinner: Pan-seared Salmon with steamed broccoli and creamy mashed potatoes.',
    '99',
  ),
];
