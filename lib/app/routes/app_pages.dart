import 'package:get/get.dart';

import '../../modules/auth/login_binding.dart';
import '../../modules/auth/login_view.dart';
import '../../modules/splash/splash_binding.dart';
import '../../modules/splash/splash_view.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => SplashView(),
    binding: SplashBinding()),
    GetPage(name: AppRoutes.login, page: () => LoginView(),

      binding: LoginBinding(),
    ),
    // GetPage(name: AppRoutes.dashboard, page: () => DashboardView()),
  ];
}
