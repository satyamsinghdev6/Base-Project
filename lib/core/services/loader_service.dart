
import '../../exports.dart';

class LoaderService extends GetxService {
  final RxBool isLoading = false.obs;

  void show() => isLoading.value = true;

  void hide() => isLoading.value = false;
}
