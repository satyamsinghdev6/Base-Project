

import '../../exports.dart';

class MediaPickerDialog {
  static void show({
    required Function() onCamera,
    required Function() onGallery,
  }) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(5.wp),
        decoration: BoxDecoration(
          color: Get.isDarkMode
              ? Colors.black
              : Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(25.rpx),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppButton(
              text: "Camera",
              onTap: () {
                Get.back();
                onCamera();
              },
            ),
            SizedBox(height: 2.hp),
            AppButton(
              text: "Gallery",
              type: ButtonType.outline,
              onTap: () {
                Get.back();
                onGallery();
              },
            ),
          ],
        ),
      ),
    );
  }
}
