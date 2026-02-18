import '../../exports.dart';
import '../utils/app_feedback.dart';

class PermissionService extends GetxService {
  Future<bool> request(Permission permission) async {
    final status = await permission.request();

    if (status.isGranted) return true;

    if (status.isPermanentlyDenied) {
      confirmDia(
        title: "Permission Required",
        message:
        "Permission permanently denied. Open settings?",
        onYes: openAppSettings,
      );
    } else {
      errorToast("Permission denied");
    }

    return false;
  }
}
