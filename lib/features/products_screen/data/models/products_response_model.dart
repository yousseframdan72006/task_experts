import 'package:json_annotation/json_annotation.dart';
import 'package:lumi_orders/features/products_screen/data/models/product_api_model.dart';

part 'products_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ProductsResponseModel {
  final List<ProductApiModel> products;
  final int total;
  final int skip;
  final int limit;

  const ProductsResponseModel({
    required this.products,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory ProductsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProductsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductsResponseModelToJson(this);
}
