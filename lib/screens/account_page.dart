import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/auth_manager.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    final authManager = context.watch<AuthManager>();
    final user = authManager.user;

    if (user != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Account'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () async {
                await authManager.logout();
                setState(() {});
              },
            ),
          ],
        ),
        body: Center(
          child: Text('Welcome, ${user.name}!'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Account'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_errorMessage != null)
              Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
            if (authManager.isLoading)
              const CircularProgressIndicator()
            else
              ElevatedButton(
                onPressed: _login,
                child: const Text('Login'),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _login() async {
    final authManager = context.read<AuthManager>();
    // Mock login with test credentials
    const email = 'test@example.com';
    const password = 'password';

    final success = await authManager.login(email, password);
    if (success) {
      setState(() {});
    } else {
      setState(() {
        _errorMessage = 'Login failed';
      });
    }
  }
}