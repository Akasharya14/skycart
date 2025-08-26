import 'package:flutter/material.dart';

class FavoritesProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _favorites = [];

  List<Map<String, dynamic>> get favorites => _favorites;

  /// Add product to favorites
  void addFavorite(Map<String, dynamic> product) {
    final existing = _favorites.any((item) => item['id'] == product['id']);
    if (!existing) {
      _favorites.add(product);
      notifyListeners();
    }
  }

  /// Remove product from favorites
  void removeFavorite(dynamic productId) {
    _favorites.removeWhere((item) => item['id'].toString() == productId.toString());
    notifyListeners();
  }


  /// Check if product is favorite
  bool isFavorite(String productId) {
    return _favorites.any((item) => item['id'] == productId);
  }
}
