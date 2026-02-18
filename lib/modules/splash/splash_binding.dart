import 'package:bds/modules/splash/splash_controller.dart';

import '../../exports.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
  }
}
