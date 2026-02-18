import '../../exports.dart';

class ConnectivityService extends GetxService {
  final RxBool isOnline = true.obs;

  @override
  void onInit() {
    Connectivity().onConnectivityChanged.listen((result) {
      isOnline.value = result != ConnectivityResult.none;
    });
    super.onInit();
  }
}
