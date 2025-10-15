import 'package:flutter/material.dart';
import 'package:uts_firebase_auth/services/auth_service.dart';

/// HomePage
/// ----------------------------------------------
/// Halaman utama setelah login.
/// Menampilkan email user & tombol logout.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final _authService = AuthService();
    final user = _authService.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await _authService.logout();
            },
          )
        ],
      ),
      body: Center(
        child: Text(
          'Halo, ${user?.email ?? 'User'} 👋',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
