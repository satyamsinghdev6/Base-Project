import 'package:dio/dio.dart';

import '../../exports.dart' as u;
import '../services/storage_service.dart';

class ApiInterceptor extends Interceptor {
  final StorageService storage = u.Get.find();

  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler) async {

    final token = await storage.read("access_token");

    if (token != null) {
      options.headers["Authorization"] = "Bearer $token";
    }

    return handler.next(options);
  }

  @override
  void onResponse(
      Response response,
      ResponseInterceptorHandler handler) async {

    final data = response.data;

    if (data is Map && data['status'] == 419) {
      await _handleTokenExpired();
      return;
    }

    return handler.next(response);
  }

  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler) {
    u.AppLogger().error(err.toString());
    return handler.next(err);
  }

  Future<void> _handleTokenExpired() async {
    await storage.write("access_token", "");
    u.Get.offAllNamed(u.AppRoutes.login);
  }
}
