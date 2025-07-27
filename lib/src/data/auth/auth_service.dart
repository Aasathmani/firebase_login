import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  Future<User?> signUp(String email, String password) async {
    try {
      final response = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      if (response.user != null) {
        return response.user;
      } else {
        throw Exception('Something went wrong');
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<User?> signInMethod(String email, String password) async {
    try {
      final response = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (response.user != null) {
        return response.user;
      } else {
        throw Exception('User not found');
      }
    }  on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'Authentication failed');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
