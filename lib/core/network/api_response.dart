/// API Response Wrapper untuk standardisasi response
/// Memudahkan handling success, loading, dan error state
sealed class ApiResponse<T> {
  const ApiResponse();
}

/// Success state dengan data
class ApiSuccess<T> extends ApiResponse<T> {
  final T data;
  final String? message;

  const ApiSuccess({required this.data, this.message});
}

/// Loading state
class ApiLoading<T> extends ApiResponse<T> {
  const ApiLoading();
}

/// Error state dengan error details
class ApiError<T> extends ApiResponse<T> {
  final String message;
  final int? statusCode;
  final dynamic error;

  const ApiError({required this.message, this.statusCode, this.error});
}

/// Extension untuk memudahkan penggunaan
extension ApiResponseX<T> on ApiResponse<T> {
  /// Check if response is success
  bool get isSuccess => this is ApiSuccess<T>;

  /// Check if response is loading
  bool get isLoading => this is ApiLoading<T>;

  /// Check if response is error
  bool get isError => this is ApiError<T>;

  /// Get data if success, null otherwise
  T? get dataOrNull {
    if (this is ApiSuccess<T>) {
      return (this as ApiSuccess<T>).data;
    }
    return null;
  }

  /// Get error message if error, null otherwise
  String? get errorOrNull {
    if (this is ApiError<T>) {
      return (this as ApiError<T>).message;
    }
    return null;
  }

  /// Pattern matching untuk handle semua state
  R when<R>({
    required R Function(T data) success,
    required R Function() loading,
    required R Function(String message) error,
  }) {
    if (this is ApiSuccess<T>) {
      return success((this as ApiSuccess<T>).data);
    } else if (this is ApiLoading<T>) {
      return loading();
    } else if (this is ApiError<T>) {
      return error((this as ApiError<T>).message);
    }
    throw Exception('Unknown ApiResponse state');
  }

  /// Pattern matching dengan optional callbacks
  R maybeWhen<R>({
    R Function(T data)? success,
    R Function()? loading,
    R Function(String message)? error,
    required R Function() orElse,
  }) {
    if (this is ApiSuccess<T> && success != null) {
      return success((this as ApiSuccess<T>).data);
    } else if (this is ApiLoading<T> && loading != null) {
      return loading();
    } else if (this is ApiError<T> && error != null) {
      return error((this as ApiError<T>).message);
    }
    return orElse();
  }
}
