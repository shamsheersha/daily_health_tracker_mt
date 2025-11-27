import 'package:daily_health_tracker_mt/controllers/auth_controller.dart';
import 'package:daily_health_tracker_mt/routes/app_routes.dart';
import 'package:daily_health_tracker_mt/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ProfileController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  String get userName => _authService.currentUser.value?.firstName ?? 'User';
  String get userEmail => _authService.currentUser.value?.email ?? '';
  String? get userPhoto => _authService.currentUser.value?.avatar;

  Future<void> logout() async {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Get.back(); 
              
              Get.dialog(
                const Center(
                  child: CircularProgressIndicator(),
                ),
                barrierDismissible: false,
              );
              
              await _authService.signOut();
              
              Get.back();
              
              Get.offAllNamed(AppRoutes.login);
              
              Get.snackbar(
                'Logged Out',
                'You have been successfully logged out',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}