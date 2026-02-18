import 'package:get/get.dart';
import '../../core/network/api_client.dart';
import '../../core/services/connectivity_service.dart';
import '../../core/services/loader_service.dart';
import '../../core/services/permission_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ApiClient());
    Get.put(LoaderService());
    Get.put(PermissionService());
    Get.put(ConnectivityService());
  }
}
