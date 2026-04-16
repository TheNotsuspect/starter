import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'restaurant_landscape_card.dart';
import '../models/restaurant.dart';
import '../models/models.dart';

class RestaurantSection extends StatelessWidget {
  final List<Restaurant> restaurants;

  const RestaurantSection({
    super.key,
    required this.restaurants,
  });

  @override
  Widget build(BuildContext context) {
    final cartManager = context.watch<CartManager>();
    final ordersManager = context.watch<OrderManager>();
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 16.0, bottom: 8.0),
            child: Text(
              'Food near me',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(
            height: 230,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: restaurants.length,
              itemBuilder: (context, index) {
                final restaurant = restaurants[index];
                return SizedBox(
                  width: 300,
                  child: GestureDetector(
                    onTap: () {
                      final String currentTab = GoRouterState.of(context).pathParameters['tab'] ?? '0';
                      context.go('/$currentTab/restaurant', extra: {
                        'restaurant': restaurant,
                        'cartManager': cartManager,
                        'ordersManager': ordersManager,
                      });
                    },
                    child: RestaurantLandscapeCard(
                      restaurant: restaurant,
                      cartManager: cartManager,
                      ordersManager: ordersManager,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}