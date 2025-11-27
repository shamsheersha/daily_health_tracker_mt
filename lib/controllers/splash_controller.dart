import 'dart:developer';

import 'package:daily_health_tracker_mt/routes/app_routes.dart';
import 'package:daily_health_tracker_mt/services/auth_service.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

class SplashController extends GetxController{
  final AuthService _authService = Get.find<AuthService>();
  @override
  void onInit() {
    super.onInit();
    _navigateToNext();
  }

  Future<void> _navigateToNext()async {
    await Future.delayed(const Duration(seconds: 2));

    if(_authService.isLoggedIn){
      log('User is logged in, navigating to Dashboard');
      Get.offAllNamed(AppRoutes.dashBoard);
    }else {
      log('User is not logged in, navigating to Login');
      Get.offAllNamed(AppRoutes.login);
    }
  }
}