class Review {
  final String? id;
  final int productId;
  final String review;
  final int rating;

  Review({
    this.id,
    required this.productId,
    required this.review,
    required this.rating,
  });

  // =========================
  // FROM JSON
  // =========================
  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['_id']?.toString(), // aman walau null
      productId: (json['product_id'] as num).toInt(),
      review: json['review']?.toString() ?? '',
      rating: (json['rating'] as num).toInt(),
    );
  }

  // =========================
  // TO JSON (POST)
  // =========================
  Map<String, dynamic> toJson() {
    return {
      "product_id": productId,
      "review": review,
      "rating": rating,
    };
  }

  // =========================
  // PARSE LIST FROM API
  // =========================
  static List<Review> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => Review.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
