// Mock API service with no backend or network calls.
class ApiService {
  static Future<void> init() async {
    // No backend initialization required.
  }

  static Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {
      'success': true,
      'user': {
        'id': email,
        'email': email,
        'name': email.split('@').first,
      },
      'token': 'mock_token',
    };
  }

  static Future<Map<String, dynamic>> registerUser({
    required String name,
    required String email,
    required String password,
    required String role,
    String? phone,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {'success': true, 'message': 'User registered successfully'};
  }
}
