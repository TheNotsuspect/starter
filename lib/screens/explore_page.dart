import 'package:flutter/material.dart';
import '../api/mock_yummy_service.dart';
import '../models/models.dart';
import '../components/restaurant_section.dart';
import '../components/category_section.dart';
import '../components/post_section.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final mockService = MockYummyService();
    return FutureBuilder(

      future: mockService.getExploreData(),
      builder: (context, AsyncSnapshot<ExploreData> snapshot) {

        if (snapshot.connectionState == ConnectionState.done) {

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Ошибка загрузки данных: ${snapshot.error}',
                textAlign: TextAlign.center,
              ),
            );
          }


          final restaurants = snapshot.data?.restaurants ?? [];
          final categories = snapshot.data?.categories ?? [];
          final posts = snapshot.data?.friendPosts ?? [];


          return ListView(
            padding: const EdgeInsets.only(top: 16.0),
            scrollDirection: Axis.vertical,
            children: [

              RestaurantSection(
                restaurants: restaurants,
              ),
              const SizedBox(height: 16),
              

              CategorySection(categories: categories),
              const SizedBox(height: 16),
              

              PostSection(posts: posts),
            ],
          );
        } else {

          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }
}