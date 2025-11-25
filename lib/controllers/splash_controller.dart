import 'package:get/state_manager.dart';

class SplashController extends GetxController{
  @override
  void onInit() {
    super.onInit();
    _navigateToNext();
  }

  _navigateToNext()async {
    await Future.delayed(const Duration(seconds: 2));
  }
}