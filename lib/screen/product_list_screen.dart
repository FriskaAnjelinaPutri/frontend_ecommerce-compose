import 'package:flutter/material.dart';
import 'package:latihan_produk/screen/cart_screen.dart';
import 'package:latihan_produk/screen/product_detail_screen.dart';
import 'package:latihan_produk/screen/product_form_screen.dart';
import 'package:latihan_produk/screen/review_list_screen.dart';

import '../models/product.dart';
import '../services/product_service.dart';
import '../services/cart_service.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  late Future<List<Product>> products;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  void _refresh() {
    setState(() {
      products = ProductService.getProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ================= BACKGROUND =================
      backgroundColor: const Color(0xFFFAF4EE), // soft krem/coklat

      // ================= APP BAR =================
      appBar: AppBar(
        elevation: 4,
        backgroundColor: const Color(0xFFFFF7EF), // cream coklat
        surfaceTintColor: const Color(0xFFFFF7EF),
        title: const Text(
          'Daftar Produk',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF5A3E36), // coklat gelap
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.star_rounded, color: Colors.amber),
            tooltip: 'Reviews',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReviewListScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Color(0xFF5A3E36)),
            tooltip: 'Cart',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
          ),
        ],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),

      // ================= FAB =================
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF8B5E3C), // coklat hangat
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProductFormScreen()),
          );
          _refresh();
        },
      ),

      // ================= BODY =================
      body: FutureBuilder<List<Product>>(
        future: products,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'Produk kosong',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          final data = snapshot.data!;

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            itemCount: data.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, i) {
              final p = data[i];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailScreen(product: p),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF7EF), // card krem
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.brown.withOpacity(0.1),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ================= ICON =================
                      Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF0E0), // soft cream
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.shopping_bag,
                          color: Color(0xFF8B5E3C), // coklat
                        ),
                      ),

                      const SizedBox(width: 12),

                      // ================= INFO =================
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF5A3E36),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Rp ${p.price}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF8B5E3C),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ================= ACTIONS =================
                      Column(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.add_shopping_cart,
                              color: Color(0xFF8B5E3C),
                            ),
                            onPressed: () async {
                              final success =
                                  await CartService.addProductToCart(
                                productId: p.id!,
                                quantity: 1,
                              );

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    success
                                        ? '${p.name} ditambahkan ke cart'
                                        : 'Gagal menambahkan ke cart',
                                  ),
                                  backgroundColor:
                                      success ? Colors.green : Colors.red,
                                ),
                              );
                            },
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, size: 20, color: Color(0xFF8B5E3C)),
                                onPressed: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          ProductFormScreen(product: p),
                                    ),
                                  );
                                  _refresh();
                                },
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Color.fromARGB(255, 150, 106, 102),
                                  size: 20,
                                ),
                                onPressed: () async {
                                  await ProductService.deleteProduct(p.id!);
                                  _refresh();
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
