import 'package:firebase_auth/firebase_auth.dart';

/// AuthService
/// ----------------------------------------------
/// Abstraksi semua operasi autentikasi Firebase
/// seperti login, register, dan logout.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Getter untuk user saat ini
  User? get currentUser => _auth.currentUser;

  // Register user baru
  Future<User?> register(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      throw Exception('Gagal registrasi: $e');
    }
  }

  // Login user
  Future<User?> login(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      throw Exception('Gagal login: $e');
    }
  }

  // Logout user
  Future<void> logout() async {
    await _auth.signOut();
  }
}
