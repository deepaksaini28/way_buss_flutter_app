enum UserRole { student, driver, admin }

class User {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String token;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.token,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    final roleString = json['role'] as String? ?? 'student';
    return User(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: _roleFromString(roleString),
      token: json['token'] as String? ?? '',
    );
  }

  static UserRole _roleFromString(String value) {
    switch (value.toLowerCase()) {
      case 'driver':
        return UserRole.driver;
      case 'admin':
        return UserRole.admin;
      default:
        return UserRole.student;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role.name,
      'token': token,
    };
  }
}
