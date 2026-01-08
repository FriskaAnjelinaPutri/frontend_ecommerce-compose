import 'package:flutter/material.dart';
import '../models/review.dart';
import '../services/review_service.dart';
import 'review_add_screen.dart';
import 'review_detail_screen.dart';

class ReviewListScreen extends StatefulWidget {
  final int? productId;

  const ReviewListScreen({super.key, this.productId});

  @override
  State<ReviewListScreen> createState() => _ReviewListScreenState();
}

class _ReviewListScreenState extends State<ReviewListScreen> {
  late Future<List<Review>> _futureReviews;

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  void _loadReviews() {
    _futureReviews = widget.productId == null
        ? ReviewService.getAllReviews()
        : ReviewService.getReviewsByProduct(widget.productId!);
  }

  Future<void> _openAddReview() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ReviewAddScreen(productId: widget.productId),
      ),
    );

    if (result == true && mounted) {
      setState(() {
        _loadReviews();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF4EE), // soft krem/coklat

      // ================= APP BAR =================
      appBar: AppBar(
        elevation: 4,
        centerTitle: true,
        backgroundColor: const Color(0xFFFFF7EF), // cream
        surfaceTintColor: const Color(0xFFFFF7EF),
        title: Text(
          widget.productId == null ? 'All Reviews' : 'Product Reviews',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF5A3E36), // coklat gelap
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),

      // ================= FAB =================
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddReview,
        backgroundColor: const Color(0xFF8B5E3C), // coklat hangat
        icon: const Icon(Icons.add),
        label: const Text('Add Review'),
      ),

      // ================= BODY =================
      body: FutureBuilder<List<Review>>(
        future: _futureReviews,
        builder: (context, snapshot) {
          // LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ERROR
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  snapshot.error.toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 14,
                  ),
                ),
              ),
            );
          }

          final reviews = snapshot.data ?? [];

          // EMPTY STATE
          if (reviews.isEmpty) {
            return const Center(
              child: Text(
                'No reviews found',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          // LIST VIEW
          return RefreshIndicator(
            onRefresh: () async {
              setState(() => _loadReviews());
              await _futureReviews;
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: reviews.length,
              itemBuilder: (context, index) {
                final review = reviews[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  shadowColor: Colors.brown.withOpacity(0.08),
                  color: const Color(0xFFFFF7EF), // cream card
                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    title: Text(
                      review.review,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xFF5A3E36), // coklat gelap
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        '⭐ ${review.rating}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF8B5E3C), // coklat hangat
                        ),
                      ),
                    ),
                    trailing: widget.productId == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Product ID',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                review.productId.toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF5A3E36), // coklat gelap
                                ),
                              ),
                            ],
                          )
                        : null,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ReviewDetailScreen(review: review),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
