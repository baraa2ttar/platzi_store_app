// models/user_model.dart

class User {
  final int id;
  final String name;
  final String email;
  final String password; // Optional, depending on your use case
  final String role; // e.g., "admin" or "user"

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });

  // Factory constructor for creating a User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      password: json['password'],
      role: json['role'],
    );
  }

  // Method for converting a User into JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'role': role,
    };
  }
}