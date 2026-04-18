import '../errors/app_error.dart';

/// Generic API Result — wraps success data OR an AppError
class ApiResult<T> {
  final T? data;
  final AppError? error;
  final bool isSuccess;

  const ApiResult._({this.data, this.error, required this.isSuccess});

  factory ApiResult.success(T data) => ApiResult._(data: data, isSuccess: true);

  factory ApiResult.failure(AppError error) =>
      ApiResult._(error: error, isSuccess: false);

  bool get isFailure => !isSuccess;

  /// Execute different callbacks based on result
  R when<R>({
    required R Function(T data) success,
    required R Function(AppError error) failure,
  }) {
    if (isSuccess) return success(data as T);
    return failure(error!);
  }
}

/// Standard server response envelope
/// Assumes your API always returns:
/// { "status": 200, "message": "...", "data": {...} }
class ApiResponse {
  final int status;
  final String message;
  final dynamic data;

  const ApiResponse({required this.status, required this.message, this.data});

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      status: json['status'] as int? ?? 0,
      message: json['message'] as String? ?? '',
      data: json['data'],
    );
  }

  bool get isSuccess => status == 200;
}
