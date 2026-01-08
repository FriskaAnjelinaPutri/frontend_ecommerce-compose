import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? product;
  const ProductFormScreen({Key? key, this.product}) : super(key: key);

  @override
  _ProductFormScreenState createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late String name;
  late double price;
  late String description;

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      name = widget.product!.name;
      price = widget.product!.price;
      description = widget.product!.description ?? '';
    } else {
      name = '';
      price = 0;
      description = '';
    }
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save();

    final product = Product(
      id: widget.product?.id,
      name: name,
      price: price,
      description: description,
    );

    try {
      if (widget.product == null) {
        await ProductService.createProduct(product);
      } else {
        await ProductService.updateProduct(product);
      }
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save product: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      prefixIcon: Icon(icon, color: const Color(0xFF8B5E3C)),
      filled: true,
      fillColor: const Color(0xFFFFF7EF), // card cream
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: const Color(0xFF8B5E3C), // coklat
          width: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.product != null;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF4EE), // background krem/coklat

      // ================= APP BAR =================
      appBar: AppBar(
        elevation: 4,
        centerTitle: true,
        backgroundColor: const Color(0xFFFFF7EF),
        surfaceTintColor: const Color(0xFFFFF7EF),
        title: Text(
          isEdit ? 'Edit Product' : 'Add Product',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF5A3E36), // coklat gelap
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),

      // ================= BODY =================
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                // ================= HEADER =================
                Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF0E0), // soft cream
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.brown.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isEdit ? Icons.edit : Icons.add_box,
                        color: const Color(0xFF8B5E3C), // coklat
                        size: 32,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          isEdit
                              ? 'Update product information'
                              : 'Add new product to your store',
                          style: const TextStyle(
                            color: Color(0xFF5A3E36),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ================= NAME =================
                TextFormField(
                  initialValue: name,
                  decoration:
                      _inputDecoration('Product Name', Icons.shopping_bag),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Name required' : null,
                  onSaved: (val) => name = val ?? '',
                ),
                const SizedBox(height: 16),

                // ================= PRICE =================
                TextFormField(
                  initialValue: price == 0 ? '' : price.toString(),
                  decoration: _inputDecoration('Price', Icons.attach_money),
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Price required' : null,
                  onSaved: (val) => price = double.tryParse(val ?? '0') ?? 0,
                ),
                const SizedBox(height: 16),

                // ================= DESCRIPTION =================
                TextFormField(
                  initialValue: description,
                  decoration:
                      _inputDecoration('Description', Icons.description),
                  maxLines: 4,
                  onSaved: (val) => description = val ?? '',
                ),
                const SizedBox(height: 32),

                // ================= SAVE BUTTON =================
                SizedBox(
                  height: 54,
                  child: ElevatedButton(
                    onPressed: _saveProduct,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8B5E3C), // coklat hangat
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.save),
                        const SizedBox(width: 8),
                        Text(
                          isEdit ? 'Update Product' : 'Save Product',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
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
