import 'package:flutter/material.dart';
import '../models/review.dart';

class ReviewDetailScreen extends StatelessWidget {
  final Review review;

  const ReviewDetailScreen({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF4EE), // soft krem/coklat
      appBar: AppBar(
        elevation: 4,
        centerTitle: true,
        backgroundColor: const Color(0xFFFFF7EF), // cream
        surfaceTintColor: const Color(0xFFFFF7EF),
        title: const Text(
          'Review Detail',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF5A3E36), // coklat gelap
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          shadowColor: Colors.brown.withOpacity(0.08),
          color: const Color(0xFFFFF7EF), // cream card
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ================= REVIEW CONTENT =================
                Text(
                  review.review,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                    color: Color(0xFF5A3E36), // coklat gelap
                  ),
                ),
                const SizedBox(height: 20),

                // ================= RATING =================
                Row(
                  children: [
                    const Text(
                      'Rating: ',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF5A3E36), // coklat gelap
                      ),
                    ),
                    // ⭐ visual
                    for (int i = 0; i < review.rating; i++)
                      const Icon(Icons.star, color: Colors.amber, size: 22),
                    for (int i = review.rating; i < 5; i++)
                      const Icon(Icons.star_border, color: Colors.grey, size: 22),
                  ],
                ),
                const SizedBox(height: 16),

                // ================= PRODUCT ID =================
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF0E0), // soft cream
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Product ID: ${review.productId}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF5A3E36), // coklat gelap
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
