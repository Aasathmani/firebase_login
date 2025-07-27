import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:macro_global/src/application/bloc/model/user_model.dart';
import 'package:macro_global/src/data/auth/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  static AuthRepository? instance;
  final AuthServices authServices;
  AuthRepository({required this.authServices});

  Future getSignIn(String email, String password) async {
    final User? dataFromResponse = await authServices.signInMethod(
      email,
      password,
    );
    if (dataFromResponse != null) {
      return AppUser.fromFirebaseUser(dataFromResponse);
    }
  }

  Future getSignUp(String email, String password) async {
    final dataFromResponse = await authServices.signUp(email, password);
    if (dataFromResponse != null) {
      return AppUser.fromFirebaseUser(dataFromResponse);
    }
  }

  Future<void> saveUserToSharedPrefs(AppUser user) async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = jsonEncode(user.toJson());
    await prefs.setString('app_user', userJson);
  }

  Future<AppUser?> getUserFromSharedPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('app_user');

    if (userJson == null) return null;

    final Map<String, dynamic> userMap = jsonDecode(userJson);
    return AppUser.fromJson(userMap);
  }

  Future<void> clearUserFromSharedPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('app_user');
  }
}
