import 'dart:convert';

import 'package:daily_health_tracker_mt/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends GetxService{
final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
  );
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;

  Future<AuthService> init() async {
    await _checkLoginStatus();
    return this;
  }

  Future<void> _checkLoginStatus()async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedUser = prefs.getString('user');

      if(savedUser == null)return;

      final googleUser = await _googleSignIn.signInSilently();

      if(googleUser != null){
        final nameParts = (googleUser.displayName ?? '').split('');
        final firstName = nameParts.isNotEmpty? nameParts.first : '';
        final lastName = nameParts.length > 1 ? nameParts.sublist(1).join('') : '';


        currentUser.value = UserModel(id: googleUser.id, email: googleUser.email, firstName: firstName, lastName: lastName, avatar: googleUser.photoUrl ?? '');

      }
    }catch (e) {
      throw Exception('Logic check error $e');
    }
  }


}