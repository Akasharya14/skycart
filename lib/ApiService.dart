import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://api.escuelajs.co/api/v1";

  // Fetch all products
  Future<List<dynamic>> fetchProducts() async {
    final response = await http.get(Uri.parse("$baseUrl/products"));

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    } else {
      throw Exception("Failed to load products");
    }
  }

  // Fetch products by category id
  Future<List<dynamic>> fetchProductsByCategory(int categoryId) async {
    final response =
    await http.get(Uri.parse("$baseUrl/categories/$categoryId/products"));

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    } else {
      throw Exception("Failed to load products by category");
    }
  }
}










