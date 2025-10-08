import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductService {
  static const String baseUrl = "http://localhost:3000/products";

  static Future<List<dynamic>> fetchProducts() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception("Failed to load products");
  }

  static Future<void> createProduct(Map<String, dynamic> product) async {
    final response = await http.post(Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(product));
    if (response.statusCode != 201) {
      throw Exception("Failed to create product");
    }
  }

  static Future<void> updateProduct(String id, Map<String, dynamic> product) async {
    final response = await http.put(Uri.parse("$baseUrl/$id"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(product));
    if (response.statusCode != 200) {
      throw Exception("Failed to update product");
    }
  }

  static Future<void> deleteProduct(String id) async {
    final response = await http.delete(Uri.parse("$baseUrl/$id"));
    if (response.statusCode != 200) {
      throw Exception("Failed to delete product");
    }
  }
}
