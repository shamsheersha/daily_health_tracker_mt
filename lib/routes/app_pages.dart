import 'package:daily_health_tracker_mt/controllers/splash_controller.dart';
import 'package:daily_health_tracker_mt/routes/app_routes.dart';
import 'package:daily_health_tracker_mt/views/splash_view.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () =>  SplashView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SplashController>(() => SplashController());
      }),
    ),
  //   GetPage(
  //     name: AppRoutes.LOGIN,
  //     page: () => const LoginView(),
  //     binding: BindingsBuilder(() {
  //       Get.lazyPut<AuthController>(() => AuthController());
  //     }),
  //   ),
  //   GetPage(
  //     name: AppRoutes.DASHBOARD,
  //     page: () => const DashboardView(),
  //     binding: BindingsBuilder(() {
  //       Get.lazyPut<DashboardController>(() => DashboardController());
  //     }),
  //   ),
  //   GetPage(
  //     name: AppRoutes.GRAPH,
  //     page: () => const GraphView(),
  //     binding: BindingsBuilder(() {
  //       Get.lazyPut<GraphController>(() => GraphController());
  //     }),
  //   ),
  //   GetPage(
  //     name: AppRoutes.ACTIVITY,
  //     page: () => const ActivityView(),
  //     binding: BindingsBuilder(() {
  //       Get.lazyPut<ActivityController>(() => ActivityController());
  //     }),
  //   ),
  //   GetPage(
  //     name: AppRoutes.PROFILE,
  //     page: () => const ProfileView(),
  //     binding: BindingsBuilder(() {
  //       Get.lazyPut<ProfileController>(() => ProfileController());
  //     }),
  //   ),
  ];
}