import '../../exports.dart';

class AppErrorHandler {
  static void handle(String message, {bool showDialog = false}) {
    if (showDialog) {
      Get.defaultDialog(
        title: "Error",
        middleText: message,
        confirm: ElevatedButton(
          onPressed: Get.back,
          child: const Text("OK"),
        ),
      );
    } else {
      Get.snackbar(
        "Error",
        message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
