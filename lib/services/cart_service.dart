import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/CartResponse.dart';

class CartService {
  // =====================================================
  // Android Emulator : http://10.0.2.2:8000
  // Web / Desktop    : http://localhost:8000
  // =====================================================
  static const String baseUrl = "http://localhost:8000";

  // =====================================================
  // GET CART → CartResponse
  // =====================================================
  static Future<CartResponse?> getCart() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/carts'),
        headers: {'Content-Type': 'application/json'},
      );

      print('getCart response: ${response.body}');

      if (response.statusCode != 200) {
        throw Exception('HTTP ${response.statusCode}');
      }

      final Map<String, dynamic> body = jsonDecode(response.body);

      return CartResponse.fromJson(body);
    } catch (e) {
      print('❌ Error getCart: $e');
      return null;
    }
  }

  // =====================================================
  // ADD PRODUCT TO CART
  // =====================================================
  static Future<bool> addProductToCart({
    required int productId,
    int quantity = 1,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/carts'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'product_id': productId,
          'quantity': quantity,
        }),
      );

      print('addProductToCart: ${response.statusCode} ${response.body}');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print('❌ Error addProductToCart: $e');
      return false;
    }
  }

  // =====================================================
  // DELETE CART ITEM
  // =====================================================
  static Future<bool> deleteCartItem(int productId) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/carts/$productId'),
        headers: {'Content-Type': 'application/json'},
      );

      return response.statusCode == 200;
    } catch (e) {
      print('❌ Error deleteCartItem: $e');
      return false;
    }
  }

  // alias
  static Future<bool> deleteCart(int id) => deleteCartItem(id);
}
