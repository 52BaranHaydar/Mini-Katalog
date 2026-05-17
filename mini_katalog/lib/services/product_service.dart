import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

class ProductService {
  static const String _assetPath = 'assets/data/products.json';

  Future<List<Product>> loadProducts() async {
    final jsonString = await rootBundle.loadString(_assetPath);
    final decoded = json.decode(jsonString) as Map<String, dynamic>;
    final data = decoded['data'] as List<dynamic>;

    return data
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
