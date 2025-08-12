import 'package:go_router/go_router.dart';
import 'package:test/main.dart';
import 'package:test/models/product.model.dart';
import 'package:test/views/filter.view.dart';
import 'package:test/views/product_details.view.dart';
import 'package:test/views/search.view.dart';
import 'package:test/views/search_result.view.dart';

final GoRouter goRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (context, state) {
        return HomeScreen();
      },
      routes: [
        GoRoute(
          path: '/product_details',
          builder: (context, state) {
            Product product = state.extra as Product;
            return ProductScreen(prod: product);
          },
        ),
        GoRoute(
          path: '/search_result',
          builder: (context, state) {
            return SearchResultScreen();
          },
        ),
        GoRoute(
          path: '/filter',
          builder: (context, state) {
            print(state.extra);
            Map<String, dynamic> data = state.extra as Map<String, dynamic>;
            return FilterScreen(
              rawData: data['rawData'],
              initFilters: data['filter'],
            );
          },
        ),
        GoRoute(
          path: '/search',
          builder: (context, state) {
            // List<Map<String, dynamic>> data =
            //     state.extra as List<Map<String, dynamic>>;
            return SearchScreen();
            // return SearchScreen(refinedData: data);
          },
        ),
      ],
    ),
  ],
);
