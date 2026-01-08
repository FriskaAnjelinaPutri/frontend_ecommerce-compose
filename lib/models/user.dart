class User {
  final int? id;
  final String name;
  final String email;
  final String role;
  final String? createdAt;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.role,
    this.createdAt,
  });

  // =========================
  // FROM JSON (BACKEND → APP)
  // =========================
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      createdAt: json['created_at'],
    );
  }

  // =========================
  // TO JSON (APP → BACKEND)
  // =========================
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'role': role,
      // ❌ jangan kirim id & created_at saat create/update
    };
  }
}
