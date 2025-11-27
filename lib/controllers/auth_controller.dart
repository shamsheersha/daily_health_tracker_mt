import 'package:daily_health_tracker_mt/routes/app_routes.dart';
import 'package:daily_health_tracker_mt/services/auth_service.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final RxBool isLoading = false.obs;

  Future signInWithGoogle() async {
    isLoading.value = true;

    final success = await _authService.signInWithGoogle();

    if (success) {
      Get.offAllNamed(AppRoutes.dashBoard);
      Get.snackbar(
        'Success',
        'Welcome ${_authService.currentUser.value?.firstName}!',
        snackPosition: .BOTTOM,
      );
    }
    isLoading.value = false;
  }

  Future signOut() async {
    await _authService.signOut();
  }
}

