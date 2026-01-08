import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  // Desktop Flutter → localhost
  // Emulator Android → 10.0.2.2
  static const String _baseUrl = 'http://localhost:3000/products';

  // ================= GET ALL =================
  static Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List data = jsonData['data'] ?? [];
      return data.map((p) => Product.fromJson(p)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  // ================= GET BY ID =================
  static Future<Product> getProduct(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/$id'));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return Product.fromJson(jsonData['data']);
    } else {
      throw Exception('Product not found');
    }
  }

  // ================= CREATE =================
  static Future<Product> createProduct(Product product) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(product.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final jsonData = json.decode(response.body);
      return Product.fromJson(jsonData['data']);
    } else {
      throw Exception('Failed to create product');
    }
  }

  // ================= UPDATE =================
  static Future<Product> updateProduct(Product product) async {
    if (product.id == null) {
      throw Exception('Product ID is null');
    }

    final response = await http.put(
      Uri.parse('$_baseUrl/${product.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(product.toJson()),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return Product.fromJson(jsonData['data']);
    } else {
      throw Exception('Failed to update product');
    }
  }

  // ================= DELETE =================
  static Future<void> deleteProduct(int id) async {
    final response = await http.delete(Uri.parse('$_baseUrl/$id'));

    if (response.statusCode != 200) {
      throw Exception('Failed to delete product');
    }
  }
}
