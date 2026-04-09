import 'package:lumi_orders/features/products_screen/data/models/product_api_model.dart';

abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsLoaded extends ProductsState {
  final List<ProductApiModel> products;
  ProductsLoaded(this.products);
}

class ProductsOffline extends ProductsState {
  final List<ProductApiModel> cachedProducts;
  ProductsOffline(this.cachedProducts);
}

class ProductsError extends ProductsState {
  final String message;
  ProductsError(this.message);
}
