import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'constants.dart';
import 'home.dart';
import 'models/models.dart';
import 'screens/restaurant_page.dart';

class AppRouter {
  static GoRouter returnRouter({
    required void Function(bool) changeTheme,
    required void Function(int) changeColor,
    required ColorSelection colorSelected,
  }) {
    return GoRouter(
      initialLocation: '/0',
      routes: [
        GoRoute(
          path: '/:tab',
          builder: (context, state) {
            final tab = int.tryParse(state.pathParameters['tab'] ?? '0') ?? 0;
            return Home(
              key: state.pageKey,
              appTitle: 'Yummy',
              changeTheme: changeTheme,
              changeColor: changeColor,
              colorSelected: colorSelected,
              currentTab: tab,
            );
          },
          routes: [
            GoRoute(
              path: 'restaurant',
              builder: (context, state) {
                final args = state.extra as Map<String, dynamic>;
                return RestaurantPage(
                  restaurant: args['restaurant'] as Restaurant,
                  cartManager: args['cartManager'] as CartManager,
                  ordersManager: args['ordersManager'] as OrderManager,
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}