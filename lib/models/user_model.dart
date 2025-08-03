// models/user_model.dart

class User {
  final int id;
  final String name;
  final String email;
  final String password; // Optional, depending on your use case
  final String role; // e.g., "admin" or "user"
  final String avatar; // User profile image URL

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    required this.avatar,
  });

  // Factory constructor for creating a User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      password: json['password'],
      role: json['role'],
      avatar: json['avatar'] ?? '',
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
      'avatar': avatar,
    };
  }
}
