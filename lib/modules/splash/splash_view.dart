import 'package:bds/modules/splash/splash_controller.dart';

import '../../exports.dart';
import '../../core/widgets/app_text.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.purple],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            FlutterLogo(size: 18.wp),

            SizedBox(height: 4.hp),

            AppText.h1(
              "Base Project",
              color: Colors.white,
            ),

            SizedBox(height: 1.hp),

            AppText.body(
              "Enterprise Architecture",
              color: Colors.white70,
            ),

            SizedBox(height: 6.hp),

            const CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
