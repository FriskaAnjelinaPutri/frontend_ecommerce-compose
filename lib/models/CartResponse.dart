import 'cart_item.dart';

class CartResponse {
  final List<CartItem> items;
  final int total;

  CartResponse({
    required this.items,
    required this.total,
  });

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] == null) {
      throw Exception('Response tidak memiliki field data');
    }

    final data = json['data'];

    if (data['items'] == null || data['items'] is! List) {
      throw Exception('Format items cart tidak valid');
    }

    return CartResponse(
      items: (data['items'] as List)
          .map<CartItem>((e) => CartItem.fromJson(e))
          .toList(),
      total: (data['total'] ?? 0).toInt(),
    );
  }
}
