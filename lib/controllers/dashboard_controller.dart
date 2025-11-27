import 'package:daily_health_tracker_mt/services/auth_service.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

class DashboardController extends GetxController{
  final AuthService _authService = Get.find<AuthService>();

  final RxInt currentNavIndex = 0.obs;
  final RxInt countdownSeconds = 600.obs;
  final RxBool isTimerRunning = false.obs;


  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    startCountdown();
  } 

  changeNavIndex(int index){
    currentNavIndex.value = index;
  }

  void startCountdown(){
    isTimerRunning.value = true;
    _countdown();
  }

  void _countdown() async {
    while(countdownSeconds.value > 0 && isTimerRunning.value){
      await Future.delayed(const Duration(seconds: 1));
      countdownSeconds.value--;
    }

    if(countdownSeconds.value == 0) {
      resetTimer();
      Get.snackbar('Reminder', 'Timer for your next walk!',snackPosition: SnackPosition.BOTTOM);
    }
  }

  void resetTimer(){
    isTimerRunning.value = false;
    countdownSeconds.value = 600;
  }

  void stopTimer(){
    isTimerRunning.value = false;
  }

  String get formattedTime {
    final minutes = (countdownSeconds.value / 60).floor();
    final seconds = countdownSeconds.value % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  } 

  String get userName => _authService.currentUser.value?.firstName ?? 'User';
  String? get userPhoto => _authService.currentUser.value?.avatar;
  String get userEmail => _authService.currentUser.value?.email ?? '';
}