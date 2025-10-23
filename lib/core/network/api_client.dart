import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'api_endpoints.dart';

/// API Client - Centralized HTTP client dengan type safety
/// Singleton pattern untuk memastikan hanya ada satu instance
class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  late final Dio _dio;

  factory ApiClient() => _instance;

  ApiClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _initializeInterceptors();
  }

  void _initializeInterceptors() {
    // Pretty logger untuk development
    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
      ),
    );

    // Auth & Error interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // TODO: Add authentication token
          // final token = TokenManager.getToken();
          // if (token != null) {
          //   options.headers['Authorization'] = 'Bearer $token';
          // }
          return handler.next(options);
        },
        onError: (error, handler) {
          // Handle global errors
          _handleError(error);
          return handler.next(error);
        },
      ),
    );
  }

  void _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        throw TimeoutException(error.message);
      case DioExceptionType.badResponse:
        _handleHttpError(error.response?.statusCode);
        break;
      case DioExceptionType.cancel:
        throw RequestCancelledException();
      default:
        throw NetworkException(error.message);
    }
  }

  void _handleHttpError(int? statusCode) {
    switch (statusCode) {
      case 400:
        throw BadRequestException();
      case 401:
        throw UnauthorizedException();
      case 403:
        throw ForbiddenException();
      case 404:
        throw NotFoundException();
      case 500:
      case 502:
      case 503:
        throw ServerException();
      default:
        throw UnknownException();
    }
  }

  // GET request dengan type safety
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    required T Function(dynamic) parser,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
      return parser(response.data);
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // POST request dengan type safety
  Future<T> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    required T Function(dynamic) parser,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return parser(response.data);
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // PUT request dengan type safety
  Future<T> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    required T Function(dynamic) parser,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return parser(response.data);
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // DELETE request dengan type safety
  Future<T> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    required T Function(dynamic) parser,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return parser(response.data);
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // PATCH request dengan type safety
  Future<T> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    required T Function(dynamic) parser,
  }) async {
    try {
      final response = await _dio.patch(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return parser(response.data);
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }
}

// Custom Exceptions
class TimeoutException implements Exception {
  final String? message;
  TimeoutException([this.message]);

  @override
  String toString() => message ?? 'Request timeout';
}

class NetworkException implements Exception {
  final String? message;
  NetworkException([this.message]);

  @override
  String toString() => message ?? 'Network error occurred';
}

class BadRequestException implements Exception {
  @override
  String toString() => 'Bad request';
}

class UnauthorizedException implements Exception {
  @override
  String toString() => 'Unauthorized access';
}

class ForbiddenException implements Exception {
  @override
  String toString() => 'Access forbidden';
}

class NotFoundException implements Exception {
  @override
  String toString() => 'Resource not found';
}

class ServerException implements Exception {
  @override
  String toString() => 'Server error occurred';
}

class UnknownException implements Exception {
  @override
  String toString() => 'Unknown error occurred';
}

class RequestCancelledException implements Exception {
  @override
  String toString() => 'Request cancelled';
}
