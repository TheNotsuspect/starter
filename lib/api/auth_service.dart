import '../models/user.dart';

class AuthService {
  static const String baseUrl = 'https://your-api.com'; // Replace with real API

  Future<User?> login(String email, String password) async {
    // Mock API call
    await Future.delayed(const Duration(seconds: 1));

    if (email == 'test@example.com' && password == 'password') {
      return User(id: '1', email: email, name: 'Test User');
    }
    return null;
  }

  Future<User?> register(String name, String email, String password) async {
    // Mock API call
    await Future.delayed(const Duration(seconds: 1));

    return User(id: DateTime.now().toString(), email: email, name: name);
  }

  // In real app, add logout API call if needed
}