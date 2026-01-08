import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class UserService {
  // Flutter Web / Desktop
  static const String _baseUrl = 'http://localhost:4000/users';

  // ===========================
  // GET ALL USERS
  // ===========================
  static Future<List<User>> getUsers() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode != 200) {
        throw Exception('Failed to fetch users');
      }

      // ✅ RESPONSE ADALAH LIST
      final List<dynamic> decoded =
          json.decode(response.body);

      return decoded
          .map<User>((e) => User.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Error fetching users: $e');
    }
  }

  // ===========================
  // GET USER BY ID
  // ===========================
  static Future<User> getUser(int id) async {
    try {
      final response =
          await http.get(Uri.parse('$_baseUrl/$id'));

      if (response.statusCode == 200) {
        // ✅ RESPONSE ADALAH OBJECT
        final Map<String, dynamic> decoded =
            json.decode(response.body);

        return User.fromJson(decoded);
      } else if (response.statusCode == 404) {
        throw Exception('User not found');
      } else {
        throw Exception('Failed to fetch user');
      }
    } catch (e) {
      throw Exception('Error fetching user: $e');
    }
  }

  // ===========================
  // CREATE USER
  // ===========================
  static Future<User> createUser(User user) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(user.toJson()),
      );

      if (response.statusCode == 201 ||
          response.statusCode == 200) {
        final Map<String, dynamic> decoded =
            json.decode(response.body);

        return User.fromJson(decoded);
      } else {
        throw Exception('Failed to create user');
      }
    } catch (e) {
      throw Exception('Error creating user: $e');
    }
  }

  // ===========================
  // UPDATE USER
  // ===========================
  static Future<User> updateUser(User user) async {
    if (user.id == null) {
      throw Exception('User ID is null');
    }

    try {
      final response = await http.put(
        Uri.parse('$_baseUrl/${user.id}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(user.toJson()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> decoded =
            json.decode(response.body);

        return User.fromJson(decoded);
      } else if (response.statusCode == 404) {
        throw Exception('User not found');
      } else {
        throw Exception('Failed to update user');
      }
    } catch (e) {
      throw Exception('Error updating user: $e');
    }
  }

  // ===========================
  // DELETE USER
  // ===========================
  static Future<void> deleteUser(int id) async {
    try {
      final response =
          await http.delete(Uri.parse('$_baseUrl/$id'));

      if (response.statusCode != 200 &&
          response.statusCode != 204) {
        throw Exception('Failed to delete user');
      }
    } catch (e) {
      throw Exception('Error deleting user: $e');
    }
  }
}
