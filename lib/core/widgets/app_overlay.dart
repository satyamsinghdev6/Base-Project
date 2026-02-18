
import '../../exports.dart';
import '../services/loader_service.dart';
import 'app_loader.dart';

class AppOverlay extends StatelessWidget {
  final Widget child;

  const AppOverlay({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final loaderService = Get.find<LoaderService>();

    return Obx(() {
      return Stack(
        children: [
          child,
          if (loaderService.isLoading.value)
            const AppLoader(),
        ],
      );
    });
  }
}
