import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:lumi_orders/features/products_screen/data/models/products_response_model.dart';
import 'package:lumi_orders/features/products_screen/data/models/product_api_model.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: "https://dummyjson.com")
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @GET("/products")
  Future<ProductsResponseModel> getProducts();
}
