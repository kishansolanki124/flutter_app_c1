enum ErrorType {
  network,
  timeout,
  unauthorized,
  forbidden,
  notFound,
  serverError,
  apiError, // API returned non-200 internal status
  unknown,
}

class AppError {
  final String message;
  final ErrorType type;
  final int? httpStatusCode;
  final int? apiStatusCode; // Internal API status code
  final dynamic data;

  const AppError({
    required this.message,
    required this.type,
    this.httpStatusCode,
    this.apiStatusCode,
    this.data,
  });

  factory AppError.network() => const AppError(
    message: 'No internet connection. Please check your network.',
    type: ErrorType.network,
  );

  factory AppError.timeout() => const AppError(
    message: 'Request timed out. Please try again.',
    type: ErrorType.timeout,
  );

  factory AppError.unauthorized() => const AppError(
    message: 'Session expired. Please login again.',
    type: ErrorType.unauthorized,
    httpStatusCode: 401,
  );

  factory AppError.forbidden() => const AppError(
    message: 'You do not have permission to perform this action.',
    type: ErrorType.forbidden,
    httpStatusCode: 403,
  );

  factory AppError.notFound() => const AppError(
    message: 'The requested resource was not found.',
    type: ErrorType.notFound,
    httpStatusCode: 404,
  );

  factory AppError.serverError([String? msg]) => AppError(
    message: msg ?? 'Something went wrong on our end. Please try again.',
    type: ErrorType.serverError,
    httpStatusCode: 500,
  );

  factory AppError.apiError({
    required String message,
    required int apiStatusCode,
    dynamic data,
  }) => AppError(
    message: message,
    type: ErrorType.apiError,
    apiStatusCode: apiStatusCode,
    data: data,
  );

  factory AppError.unknown([String? msg]) => AppError(
    message: msg ?? 'An unexpected error occurred.',
    type: ErrorType.unknown,
  );

  @override
  String toString() =>
      'AppError(type: $type, message: $message, httpCode: $httpStatusCode, apiCode: $apiStatusCode)';
}
