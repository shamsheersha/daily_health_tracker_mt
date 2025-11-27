import 'package:daily_health_tracker_mt/models/health_data_model.dart';
import 'package:daily_health_tracker_mt/services/api_services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class GraphController extends GetxController{
  final ApiServices _apiServices = ApiServices();
  final RxList<HealthDataModel> healthData = <HealthDataModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString selectedPeriod = '7D'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchHealthData();
  }

  Future<void> fetchHealthData() async {
    try {
      isLoading.value = true;

      final data = await _apiServices.fetchHealthData();
      healthData.value = data;
      isLoading.value = false;
    }catch(e) {
      isLoading.value = false;
      Get.snackbar('Eroor', 'Failed to fetch health data: $e',snackPosition: .BOTTOM);
    }
  }

  void changePeriod(String period) {
    selectedPeriod.value = period;
    fetchHealthData();
  }

  int get totalSteps {
    return healthData.fold(0, (sum, item) => sum + item.steps);
  }

  double get totalCalories {
    return healthData.fold(0.0, (sum, item) => sum + item.calories);
  }

  int get avgSteps {
    if (healthData.isEmpty) return 0;
    return (totalSteps / healthData.length).round();
  }
}