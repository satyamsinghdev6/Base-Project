import 'dart:ui';

import '../../exports.dart';


  // =====================================================
  // 🔥 QUICK CALL METHODS (MINIMAL WRITING)
  // =====================================================

   void successToast(String message, {String? title}) =>
      _snack(title ?? "Success", message, Colors.green, Icons.check_circle);

   void errorToast(String message, {String? title}) =>
      _snack(title ?? "Error", message, Colors.red, Icons.cancel);

   void warningToast(String message, {String? title}) =>
      _snack(title ?? "Warning", message, Colors.orange, Icons.warning);

   void infoToast(String message, {String? title}) =>
      _snack(title ?? "Info", message, Colors.blue, Icons.info);

   void toast(String message) {
    Get.showSnackbar(
      GetSnackBar(
        message: message,
        duration: const Duration(seconds: 2),
        margin: EdgeInsets.symmetric(horizontal: 5.wp, vertical: 4.hp),
        borderRadius: 14.rpx,
        backgroundColor: Colors.black.withValues(alpha: 0.85),
      ),
    );
  }

  // =====================================================
  // 🔥 CONFIRMATION DIALOG
  // =====================================================

   void confirmDia({
    required String title,
    required String message,
    required VoidCallback onYes,
    String yesText = "Yes",
    String noText = "Cancel",
  }) {
    Get.dialog(
      _glassDialog(
        title: title,
        message: message,
        color: Colors.orange,
        icon: Icons.help_outline,
        actions: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _dialogButton(
              text: noText,
              color: Colors.grey,
              onTap: Get.back,
            ),
            _dialogButton(
              text: yesText,
              color: Colors.orange,
              onTap: () {
                Get.back();
                onYes();
              },
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // 🔥 PREMIUM GLASS DIALOG (ERROR / SUCCESS)
  // =====================================================

   void dialog({
    required String title,
    required String message,
    required Color color,
    required IconData icon,
    VoidCallback? onConfirm,
  }) {
    Get.dialog(
      _glassDialog(
        title: title,
        message: message,
        color: color,
        icon: icon,
        actions: Center(
          child: _dialogButton(
            text: "OK",
            color: color,
            onTap: () {
              Get.back();
              onConfirm?.call();
            },
          ),
        ),
      ),
    );
  }

  // =====================================================
  // 🔥 INTERNAL SNACsKBARs
  // =====================================================

   void _snack(
      String title, String message, Color color, IconData icon) {
    Get.closeAllSnackbars();

    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: color.withValues(alpha: 0.95),
      colorText: Colors.white,
      margin: EdgeInsets.all(4.wp),
      borderRadius: 18.rpx,
      icon: Icon(icon, color: Colors.white),
      duration: const Duration(seconds: 3),
      animationDuration: const Duration(milliseconds: 400),
      forwardAnimationCurve: Curves.easeOutBack,
    );
  }

  // =====================================================
  // 🔥 GLASS DIALOG WIDGET
  // =====================================================

   Widget _glassDialog({
    required String title,
    required String message,
    required Color color,
    required IconData icon,
    required Widget actions,
  }) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.all(6.wp),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(24.rpx),
            border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 42.spx, color: color),
              SizedBox(height: 2.hp),
              Text(
                title,
                style: TextStyle(
                  fontSize: 20.spx,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 1.hp),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15.spx),
              ),
              SizedBox(height: 3.hp),
              actions,
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // 🔥 DIALOG BUTTON
  // =====================================================

   Widget _dialogButton({
    required String text,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.rpx),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: 8.wp,
          vertical: 1.5.hp,
        ),
      ),
      onPressed: onTap,
      child: Text(text),
    );
  }

