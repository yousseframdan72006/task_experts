import 'package:lumi_orders/core/network/api_error_handler.dart';
import 'package:lumi_orders/core/network/api_result.dart';
import 'package:lumi_orders/core/network/api_service.dart';
import 'package:lumi_orders/features/products_screen/data/local/products_local_data_source.dart';
import 'package:lumi_orders/features/products_screen/data/models/product_api_model.dart';
import 'package:lumi_orders/features/products_screen/data/models/products_response_model.dart';
import 'package:lumi_orders/core/helpers/image_cache_helper.dart';

class ProductsRepo {
  final ApiService _apiService;
  final ProductsLocalDataSource _localDataSource;

  ProductsRepo(this._apiService, this._localDataSource);

  Future<ApiResult<ProductsResponseModel>> getProducts() async {
    try {
      final response = await _apiService.getProducts();
      await _localDataSource.cacheProducts(response.products);

      for (final product in response.products) {
        if (product.images.isNotEmpty) {
          ImageCacheHelper.preCacheImage(product.images.first);
        } else if (product.thumbnail.isNotEmpty) {
          ImageCacheHelper.preCacheImage(product.thumbnail);
        }
      }

      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  Future<List<ProductApiModel>> getCachedProducts() =>
      _localDataSource.getCachedProducts();

  Future<bool> hasCachedProducts() => _localDataSource.hasCachedProducts();
}
