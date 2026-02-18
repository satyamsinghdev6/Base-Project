import 'dart:io';
import 'package:bds/core/services/permission_service.dart';

import '../../exports.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_cropper/image_cropper.dart';

class MediaService extends GetxService {
  final ImagePicker _picker = ImagePicker();
  final PermissionService _permission =
  Get.find<PermissionService>();

  // ---------------------------------------------------
  // Multiple Image Selection
  // ---------------------------------------------------
  Future<List<File>> pickMultipleImages() async {
    final granted =
    await _permission.request(Permission.photos);
    if (!granted) return [];

    final List<XFile>? files =
    await _picker.pickMultiImage();

    if (files == null) return [];

    return files.map((e) => File(e.path)).toList();
  }

  // ---------------------------------------------------
  // Single Image Camera
  // ---------------------------------------------------
  Future<File?> pickFromCamera() async {
    final granted =
    await _permission.request(Permission.camera);
    if (!granted) return null;

    final XFile? file =
    await _picker.pickImage(source: ImageSource.camera);

    return file != null ? File(file.path) : null;
  }

  // ---------------------------------------------------
  // Crop Image
  // ---------------------------------------------------
  Future<File?> cropImage(File file) async {
    final cropped = await ImageCropper().cropImage(
      sourcePath: file.path,
      compressQuality: 100,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: "Crop Image",
        ),
        IOSUiSettings(title: "Crop Image"),
      ],
    );

    return cropped != null ? File(cropped.path) : null;
  }

  // ---------------------------------------------------
  // Compress Image
  // ---------------------------------------------------
  Future<File?> compressImage(File file) async {
    final targetPath =
        "${file.parent.path}/compressed_${file.uri.pathSegments.last}";

    final result =
    await FlutterImageCompress.compressAndGetFile(
      file.path,
      targetPath,
      quality: 70,
    );

    return result != null ? File(result.path) : null;
  }
}
