import 'package:flutter/material.dart';
import 'routes.dart';
import 'package:lumi_orders/features/products_screen/data/models/product_api_model.dart';
import '../../features/products_screen/ui/products_screen.dart';
import '../../features/product_details_screen/ui/product_details_screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.productsscreen:
        return MaterialPageRoute(builder: (_) => const OrdersScreen());
      case Routes.productDetailsScreen:
        final args = settings.arguments as ProductApiModel;
        return MaterialPageRoute(
          builder: (_) => ProductDetailsScreen(product: args),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
