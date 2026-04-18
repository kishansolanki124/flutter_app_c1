import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../api/api_response.dart';
import '../config/env_config.dart';
import '../errors/app_error.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/ssl_pinning_interceptor.dart';

class ApiClient {
  late final Dio _dio;

  static final ApiClient _instance = ApiClient._internal();

  factory ApiClient() => _instance;

  ApiClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: EnvConfig.baseUrl,
        connectTimeout: EnvConfig.connectTimeout,
        receiveTimeout: EnvConfig.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _setupInterceptors();
  }

  void _setupInterceptors() {
    _dio.interceptors.add(AuthInterceptor());

    if (EnvConfig.isDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          error: true,
          logPrint: (obj) => debugPrint(obj.toString()),
        ),
      );
    }

    // ✅ SSL Pinning — now properly wired up
    setupSslPinning(_dio);
  }

  //HTTP Methods
  Future<ApiResult<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParams,
    required T Function(dynamic) parser,
  }) async {
    return _execute(() => _dio.get(path, queryParameters: queryParams), parser);
  }

  Future<ApiResult<T>> post<T>(
    String path, {
    dynamic body,
    required T Function(dynamic) parser,
  }) async {
    return _execute(() => _dio.post(path, data: body), parser);
  }

  Future<ApiResult<T>> put<T>(
    String path, {
    dynamic body,
    required T Function(dynamic) parser,
  }) async {
    return _execute(() => _dio.put(path, data: body), parser);
  }

  Future<ApiResult<T>> delete<T>(
    String path, {
    required T Function(dynamic) parser,
  }) async {
    return _execute(() => _dio.delete(path), parser);
  }

  //Core Execution with Error Handling
  Future<ApiResult<T>> _execute<T>(
    Future<Response> Function() request,
    T Function(dynamic) parser,
  ) async {
    try {
      final response = await request();
      return _handleResponse<T>(response, parser);
    } on DioException catch (e) {
      return ApiResult.failure(_handleDioError(e));
    } catch (e) {
      return ApiResult.failure(AppError.unknown(e.toString()));
    }
  }

  ApiResult<T> _handleResponse<T>(
    Response response,
    T Function(dynamic) parser,
  ) {
    // HTTP level success (2xx)
    if (response.statusCode != null &&
        response.statusCode! >= 200 &&
        response.statusCode! < 300) {
      // Parse the envelope
      final apiResponse = ApiResponse.fromJson(
        response.data as Map<String, dynamic>,
      );

      // API-level status code check (within the JSON body)
      if (!apiResponse.isSuccess) {
        return ApiResult.failure(
          AppError.apiError(
            message: apiResponse.message,
            apiStatusCode: apiResponse.status,
            data: apiResponse.data,
          ),
        );
      }

      return ApiResult.success(parser(apiResponse.data));
    }

    return ApiResult.failure(_handleHttpError(response.statusCode));
  }

  AppError _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return AppError.timeout();

      case DioExceptionType.connectionError:
        return AppError.network();

      case DioExceptionType.badResponse:
        return _handleHttpError(e.response?.statusCode);

      default:
        return AppError.unknown(e.message);
    }
  }

  AppError _handleHttpError(int? statusCode) {
    switch (statusCode) {
      case 401:
        return AppError.unauthorized();
      case 403:
        return AppError.forbidden();
      case 404:
        return AppError.notFound();
      case 500:
      case 502:
      case 503:
        return AppError.serverError();
      default:
        return AppError.unknown('HTTP Error: $statusCode');
    }
  }
}
