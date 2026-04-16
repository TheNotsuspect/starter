import '../models/models.dart';

// Mock Yummy service that grabs sample data to mock up a food app request/response
class MockYummyService {
  // Batch request that gets both today recipes and friend's feed
  Future<ExploreData> getExploreData() async {
    final restaurantsData = await _getRestaurants();
    final categoriesData = await _getCategories();
    final friendPostsData = await _getFriendFeed();

    return ExploreData(
      restaurants: restaurantsData,
      categories: categoriesData,
      friendPosts: friendPostsData,
    );
  }

  // Get sample food categories to display in ui
  Future<List<FoodCategory>> _getCategories() async {
    // Simulate network request with mock data
    await Future.delayed(const Duration(milliseconds: 500));
    return categories;
  }

  // Get the friend posts to display in ui
  Future<List<Post>> _getFriendFeed() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return posts;
  }

  // Get the restaurants to display in ui
  Future<List<Restaurant>> _getRestaurants() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return restaurants;
  }
}