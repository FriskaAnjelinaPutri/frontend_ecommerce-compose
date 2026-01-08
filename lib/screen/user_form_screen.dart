import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/user_service.dart';

class UserFormScreen extends StatefulWidget {
  final User? user;
  const UserFormScreen({Key? key, this.user}) : super(key: key);

  @override
  _UserFormScreenState createState() => _UserFormScreenState();
}

class _UserFormScreenState extends State<UserFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String name;
  late String email;
  late String role;

  @override
  void initState() {
    super.initState();
    if (widget.user != null) {
      name = widget.user!.name;
      email = widget.user!.email;
      role = widget.user!.role;
    } else {
      name = '';
      email = '';
      role = '';
    }
  }

  Future<void> _saveUser() async {
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save();

    final user = User(
      id: widget.user?.id,
      name: name,
      email: email,
      role: role,
    );

    try {
      if (widget.user == null) {
        await UserService.createUser(user);
      } else {
        await UserService.updateUser(user);
      }
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save user: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: const Color(0xFF8B5E3C)), // coklat hangat
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF8B5E3C), width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.user != null;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF4EE), // soft krem/coklat
      appBar: AppBar(
        elevation: 4,
        centerTitle: true,
        backgroundColor: const Color(0xFFFFF7EF),
        surfaceTintColor: const Color(0xFFFFF7EF),
        title: Text(
          isEdit ? 'Edit User' : 'Add User',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF5A3E36), // coklat gelap
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            shadowColor: Colors.brown.withOpacity(0.08),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // NAME
                    TextFormField(
                      initialValue: name,
                      decoration: _inputDecoration('Name', Icons.person),
                      validator: (val) =>
                          val == null || val.isEmpty ? 'Name required' : null,
                      onSaved: (val) => name = val ?? '',
                    ),
                    const SizedBox(height: 16),

                    // EMAIL
                    TextFormField(
                      initialValue: email,
                      decoration: _inputDecoration('Email', Icons.email),
                      keyboardType: TextInputType.emailAddress,
                      validator: (val) =>
                          val == null || val.isEmpty ? 'Email required' : null,
                      onSaved: (val) => email = val ?? '',
                    ),
                    const SizedBox(height: 16),

                    // ROLE
                    TextFormField(
                      initialValue: role,
                      decoration: _inputDecoration('Role', Icons.badge),
                      validator: (val) =>
                          val == null || val.isEmpty ? 'Role required' : null,
                      onSaved: (val) => role = val ?? '',
                    ),
                    const SizedBox(height: 28),

                    // SAVE BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.save),
                        label: Text(
                          isEdit ? 'Update User' : 'Save User',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF8B5E3C), // coklat hangat
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 4,
                        ),
                        onPressed: _saveUser,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
