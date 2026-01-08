import 'package:flutter/material.dart';
import '../models/review.dart';
import '../models/product.dart';
import '../services/review_service.dart';
import '../services/product_service.dart';

class ReviewAddScreen extends StatefulWidget {
  final int? productId;

  const ReviewAddScreen({super.key, this.productId});

  @override
  State<ReviewAddScreen> createState() => _ReviewAddScreenState();
}

class _ReviewAddScreenState extends State<ReviewAddScreen> {
  final _formKey = GlobalKey<FormState>();

  List<Product> products = [];
  Product? selectedProduct;

  String reviewText = '';
  int rating = 5;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    try {
      final result = await ProductService.getProducts();
      if (!mounted) return;

      setState(() {
        products = result;
        if (widget.productId != null) {
          selectedProduct = products
              .where((p) => p.id == widget.productId)
              .cast<Product?>()
              .firstOrNull;
        }
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal load product: $e')),
      );
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    if (selectedProduct?.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih product terlebih dahulu')),
      );
      return;
    }

    _formKey.currentState!.save();
    setState(() => loading = true);

    final review = Review(
      productId: selectedProduct!.id!,
      review: reviewText,
      rating: rating,
    );

    try {
      await ReviewService.createReview(review);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan review: $e')),
      );
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  InputDecoration _inputDecoration(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: icon != null ? Icon(icon, color: Color(0xFF8B5E3C)) : null,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Color(0xFF8B5E3C), width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF4EE), // soft krem/coklat
      appBar: AppBar(
        elevation: 4,
        centerTitle: true,
        backgroundColor: const Color(0xFFFFF7EF),
        surfaceTintColor: const Color(0xFFFFF7EF),
        title: const Text(
          'Add Review',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF5A3E36),
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // ================= PRODUCT DROPDOWN =================
              DropdownButtonFormField<Product>(
                decoration: _inputDecoration('Product'),
                value: selectedProduct,
                hint: const Text('Pilih Product'),
                items: products.map((product) {
                  return DropdownMenuItem<Product>(
                    value: product,
                    child: Text(product.name),
                  );
                }).toList(),
                onChanged: widget.productId != null
                    ? null
                    : (value) => setState(() => selectedProduct = value),
                validator: (value) =>
                    value == null ? 'Product wajib dipilih' : null,
              ),
              const SizedBox(height: 16),

              // ================= REVIEW TEXT =================
              TextFormField(
                decoration: _inputDecoration('Review', icon: Icons.rate_review),
                maxLines: 3,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Review wajib diisi' : null,
                onSaved: (v) => reviewText = v!.trim(),
              ),
              const SizedBox(height: 16),

              // ================= RATING =================
              DropdownButtonFormField<int>(
                value: rating,
                decoration: _inputDecoration('Rating', icon: Icons.star),
                items: List.generate(
                  5,
                  (i) => DropdownMenuItem(
                    value: i + 1,
                    child: Text('${i + 1} ⭐'),
                  ),
                ),
                onChanged: (v) => setState(() => rating = v ?? 5),
              ),
              const SizedBox(height: 24),

              // ================= SAVE BUTTON =================
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: loading ? null : _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B5E3C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 4,
                  ),
                  child: loading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Save',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================
// EXTENSION HELPER
// =========================
extension FirstOrNullExtension<E> on Iterable<E> {
  E? get firstOrNull => isEmpty ? null : first;
}
