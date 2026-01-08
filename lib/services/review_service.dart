import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/review.dart';

class ReviewService {
  // =========================
  // BASE URL
  // =========================
  static const String _baseUrl = 'http://127.0.0.1:5002';

  // =========================
  // GET ALL REVIEWS
  // =========================
  static Future<List<Review>> getAllReviews() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/reviews'),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load reviews (${response.statusCode})',
      );
    }

    final decoded = jsonDecode(response.body);
    final List data = decoded['data'] ?? [];

    return data.map((e) => Review.fromJson(e)).toList();
  }

  // =========================
  // GET REVIEWS BY PRODUCT
  // =========================
  static Future<List<Review>> getReviewsByProduct(int productId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/reviews/$productId'),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load product reviews (${response.statusCode})',
      );
    }

    final decoded = jsonDecode(response.body);
    final List data = decoded['data'] ?? [];

    return data.map((e) => Review.fromJson(e)).toList();
  }

  // =========================
  // CREATE REVIEW (JSON)
  // =========================
  static Future<void> createReview(Review review) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/reviews'), // ✅ SAMA DENGAN BACKEND
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "product_id": review.productId,
        "review": review.review,
        "rating": review.rating,
      }),
    );

    if (response.statusCode != 201) {
      throw Exception(
        'Create review failed (${response.statusCode}) ${response.body}',
      );
    }
  }
}
