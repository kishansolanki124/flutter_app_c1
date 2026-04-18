import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;

import '../../../routes/app_routes.dart';
import '../../utils/storage_service.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = StorageService.to.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      // Token expired — clear storage and force logout
      StorageService.to.clearAll();
      Get.offAllNamed(AppRoutes.login);
    }
    super.onError(err, handler);
  }
}
