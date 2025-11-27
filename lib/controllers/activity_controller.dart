import 'package:daily_health_tracker_mt/models/activity_model.dart';
import 'package:daily_health_tracker_mt/services/api_services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ActivityController extends GetxController {
  final ApiServices _apiService = ApiServices();
  
  final RxList<ActivityModel> activities = <ActivityModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;
  final RxBool hasMore = true.obs;
  final RxInt currentPage = 1.obs;
  
  final int _limit = 10;

  @override
  void onInit() {
    super.onInit();
    fetchActivities();
  }

  Future<void> fetchActivities({bool isRefresh = false}) async {
    if (isRefresh) {
      currentPage.value = 1;
      activities.clear();
      hasMore.value = true;
    }

    if (!hasMore.value) return;

    try {
      if (currentPage.value == 1) {
        isLoading.value = true;
      } else {
        isLoadingMore.value = true;
      }

      final newActivities = await _apiService.fetchActivities(
        page: currentPage.value,
        limit: _limit,
      );

      if (newActivities.isEmpty || newActivities.length < _limit) {
        hasMore.value = false;
      }

      activities.addAll(newActivities);
      currentPage.value++;

      isLoading.value = false;
      isLoadingMore.value = false;
    } catch (e) {
      isLoading.value = false;
      isLoadingMore.value = false;
      Get.snackbar(
        'Error',
        'Failed to load activities',
        snackPosition: .BOTTOM,
      );
    }
  }

  Future<void> loadMore() async {
    if (!isLoadingMore.value && hasMore.value) {
      await fetchActivities();
    }
  }

  @override
  Future<void> refresh() async {
    await fetchActivities(isRefresh: true);
  }
}
