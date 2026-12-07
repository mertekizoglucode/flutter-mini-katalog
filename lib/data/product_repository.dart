import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/product.dart';

class ProductRepository {
  static const String _productsAssetPath = 'assets/data/products.json';

  Future<List<Product>> loadProducts() async {
    final jsonString = await rootBundle.loadString(_productsAssetPath);
    final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
    final dataList = decoded['data'] as List<dynamic>? ?? <dynamic>[];

    return dataList
        .whereType<Map<String, dynamic>>()
        .map(Product.fromJson)
        .toList();
  }
}
