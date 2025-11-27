import 'dart:convert';
import 'dart:developer';

import 'package:daily_health_tracker_mt/models/user_model.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends GetxService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;

  Future<AuthService> init() async {
    await _checkLoginStatus();
    return this;
  }

  Future<void> _checkLoginStatus() async {
    log(' Checking login status...');
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedUser = prefs.getString('user');

      if (savedUser == null) return;

      final googleUser = await _googleSignIn.signInSilently();

      if (googleUser != null) {
        final nameParts = (googleUser.displayName ?? '').split(' ');
        final firstName = nameParts.isNotEmpty ? nameParts.first : '';
        final lastName = nameParts.length > 1
            ? nameParts.sublist(1).join('')
            : '';

        currentUser.value = UserModel(
          id: googleUser.id,
          email: googleUser.email,
          firstName: firstName,
          lastName: lastName,
          avatar: googleUser.photoUrl ?? '',
        );
      }
    } catch (e) {
      throw Exception('Logic check error $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> signInWithGoogle() async {
    try {
      isLoading.value = true;

      await _googleSignIn.signOut();

      final account = await _googleSignIn.signIn();
      if (account == null) {
        isLoading.value = false;
        return false;
      }

      final displayName = account.displayName ?? '';
      final nameParts = displayName.split(' ');

      final user = UserModel(
        id: account.id,
        email: account.email,
        firstName: nameParts.isNotEmpty ? nameParts.first : '',
        lastName: nameParts.length > 1 ? nameParts.sublist(1).join('') : '',
        avatar: account.photoUrl ?? '',
      );

      currentUser.value = user;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        'user',
        jsonEncode({
          "id": user.id,
          "email": user.email,
          "first_name": user.firstName,
          "last_name": user.lastName,
          "avatar": user.avatar,
        }),
      );
      isLoading.value = false;
      return true;
    } catch (e) {
      isLoading.value = false;
      throw Exception('Google sign-in error: $e');
    } finally {
      isLoading.value = false;
    }
  }

   Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      currentUser.value = null;
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user');
    } catch (e) {
      log('Error signing out: $e');
    }
  }

  bool get isLoggedIn => currentUser.value != null;
}
