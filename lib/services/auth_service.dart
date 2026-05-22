import '../models/user.dart';

class AuthService {
  Future<User> login(String email, String password, UserRole role) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));
    // Return mock user based on role
    return User(
      id: 'mock_id',
      name: 'Mock ${role.name}',
      email: email,
      role: role,
      token: 'mock_token',
    );
  }
}
