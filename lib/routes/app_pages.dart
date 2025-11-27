import 'package:daily_health_tracker_mt/controllers/auth_controller.dart';
import 'package:daily_health_tracker_mt/controllers/dashboard_controller.dart';
import 'package:daily_health_tracker_mt/controllers/graph_controller.dart';
import 'package:daily_health_tracker_mt/controllers/splash_controller.dart';
import 'package:daily_health_tracker_mt/routes/app_routes.dart';
import 'package:daily_health_tracker_mt/views/activity_view.dart';
import 'package:daily_health_tracker_mt/views/dashboard_view.dart';
import 'package:daily_health_tracker_mt/views/graph_view.dart';
import 'package:daily_health_tracker_mt/views/login_view.dart';
import 'package:daily_health_tracker_mt/views/profile_view.dart';
import 'package:daily_health_tracker_mt/views/splash_view.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashView(),
      binding: BindingsBuilder(() {
        Get.put<SplashController>(SplashController());
      }),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AuthController>(() => AuthController());
      }),
    ),
    GetPage(
      name: AppRoutes.dashBoard,
      page: () => DashboardView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DashboardController>(() => DashboardController());
      }),
    ),
    GetPage(name: AppRoutes.graph, page: () => GraphView()),
    GetPage(name: AppRoutes.activity, page: () => ActivityView()),
    GetPage(name: AppRoutes.profile, page: ()=> ProfileView())
  ];
}
