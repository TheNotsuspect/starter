import 'restaurant.dart';
import 'food_category.dart';
import 'post.dart';

class ExploreData {
  final List<Restaurant> restaurants;
  final List<FoodCategory> categories;
  final List<Post> friendPosts;

  ExploreData({
    required this.restaurants,
    required this.categories,
    required this.friendPosts,
  });
}