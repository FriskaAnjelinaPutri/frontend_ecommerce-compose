import 'package:flutter/material.dart';
import 'package:latihan_produk/screen/product_form_screen.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({Key? key, required this.product})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF4EE), // soft krem/coklat

      // ================= APP BAR =================
      appBar: AppBar(
        elevation: 4,
        backgroundColor: const Color(0xFFFFF7EF), // cream
        surfaceTintColor: const Color(0xFFFFF7EF),
        centerTitle: true,
        title: Text(
          product.name,
          style: const TextStyle(
            color: Color(0xFF5A3E36), // coklat gelap
            fontWeight: FontWeight.bold,
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),

      // ================= BODY =================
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
                // ================= PRODUCT NAME =================
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5A3E36), // coklat gelap
                  ),
                ),
                const SizedBox(height: 12),

                // ================= PRICE =================
                Text(
                  'Rp ${product.price}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF8B5E3C), // coklat hangat
                  ),
                ),
                const SizedBox(height: 20),

                // ================= DESCRIPTION =================
                Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.brown.shade700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  product.description?.isNotEmpty == true
                      ? product.description!
                      : '-',
                  style: const TextStyle(fontSize: 16, height: 1.4),
                ),

                const Spacer(),

                // ================= ACTION BUTTONS =================
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.edit),
                        label: const Text('Edit'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 213, 196, 182), // coklat hangat
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ProductFormScreen(product: product),
                            ),
                          );
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.delete),
                        label: const Text('Delete'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 220, 170, 169),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () async {
                          await ProductService.deleteProduct(product.id!);
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
