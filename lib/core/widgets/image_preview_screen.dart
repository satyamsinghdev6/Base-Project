import 'dart:io';

import '../../exports.dart';
import 'package:photo_view/photo_view.dart';

class ImagePreviewScreen extends StatelessWidget {
  final String imagePath;
  final bool isNetwork;

  const ImagePreviewScreen({
    super.key,
    required this.imagePath,
    this.isNetwork = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PhotoView(
            imageProvider: isNetwork
                ? NetworkImage(imagePath)
                : FileImage(File(imagePath))
            as ImageProvider,
          ),
          Positioned(
            top: 6.hp,
            right: 4.wp,
            child: IconButton(
              icon: const Icon(Icons.close,
                  color: Colors.white),
              onPressed: Get.back,
            ),
          )
        ],
      ),
    );
  }
}
