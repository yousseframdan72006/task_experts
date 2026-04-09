import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lumi_orders/features/products_screen/data/models/product_api_model.dart';

class ProductsLocalDataSource {
  static const _key = 'cached_products';

  Future<void> cacheProducts(List<ProductApiModel> products) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(products.map((p) => p.toJson()).toList());
    await prefs.setString(_key, encoded);
  }

  Future<List<ProductApiModel>> getCachedProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final List<dynamic> decoded = jsonDecode(raw);
    return decoded
        .map((e) => ProductApiModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<bool> hasCachedProducts() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_key);
  }
}
