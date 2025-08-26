import 'package:flutter/material.dart';
import 'ApiService.dart';
import 'item.dart';

class ProductsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Product> _products = [];
  bool _isLoading = false;

  String _selectedCategory = "All"; // 🔹 category ka tracking

  List<Product> get products {
    if (_selectedCategory == "All") {
      return _products;
    } else {
      return _products
          .where((p) =>
      p.category.toLowerCase() == _selectedCategory.toLowerCase())
          .toList();
    }
  }

  bool get isLoading => _isLoading;

  String get selectedCategory => _selectedCategory;

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      final data = await _apiService.fetchProducts();
      _products = data.map<Product>((json) => Product.fromJson(json)).toList();
    } catch (e) {
      _products = [];
    }

    _isLoading = false;
    notifyListeners();
  }
}






