import '../core/network/api_client.dart';
import '../core/network/api_endpoints.dart';
import '../core/network/api_response.dart';
import '../models/user_model.dart';

/// User Repository - Business logic layer untuk User API
/// Menggunakan Repository pattern untuk separation of concerns
class UserRepository {
  final ApiClient _apiClient;

  UserRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  /// Get all users
  ///
  /// Returns: [ApiResponse] with [List] of [User]
  Future<ApiResponse<List<User>>> getUsers() async {
    try {
      final users = await _apiClient.get<List<User>>(
        ApiEndpoints.users,
        parser: (data) {
          final List<dynamic> jsonList = data as List<dynamic>;
          return jsonList
              .map((json) => User.fromJson(json as Map<String, dynamic>))
              .toList();
        },
      );

      return ApiSuccess(data: users);
    } on UnauthorizedException {
      return const ApiError(
        message: 'Unauthorized. Please login again.',
        statusCode: 401,
      );
    } on NotFoundException {
      return const ApiError(message: 'Users not found', statusCode: 404);
    } on TimeoutException {
      return const ApiError(message: 'Request timeout. Please try again.');
    } catch (e) {
      return ApiError(message: 'Failed to fetch users: ${e.toString()}');
    }
  }

  /// Get user by ID
  ///
  /// Returns: [ApiResponse] with [User]
  Future<ApiResponse<User>> getUserById(int id) async {
    try {
      final user = await _apiClient.get<User>(
        ApiEndpoints.userById(id),
        parser: (data) => User.fromJson(data as Map<String, dynamic>),
      );

      return ApiSuccess(data: user);
    } on NotFoundException {
      return ApiError(message: 'User with ID $id not found', statusCode: 404);
    } on TimeoutException {
      return const ApiError(message: 'Request timeout. Please try again.');
    } catch (e) {
      return ApiError(message: 'Failed to fetch user: ${e.toString()}');
    }
  }

  /// Create new user
  ///
  /// Returns: [ApiResponse] with [User]
  Future<ApiResponse<User>> createUser(User user) async {
    try {
      final createdUser = await _apiClient.post<User>(
        ApiEndpoints.usersCreate,
        data: user.toJson(),
        parser: (data) => User.fromJson(data as Map<String, dynamic>),
      );

      return ApiSuccess(
        data: createdUser,
        message: 'User created successfully',
      );
    } on BadRequestException {
      return const ApiError(message: 'Invalid user data', statusCode: 400);
    } on TimeoutException {
      return const ApiError(message: 'Request timeout. Please try again.');
    } catch (e) {
      return ApiError(message: 'Failed to create user: ${e.toString()}');
    }
  }

  /// Update user
  ///
  /// Returns: [ApiResponse] with [User]
  Future<ApiResponse<User>> updateUser(int id, User user) async {
    try {
      final updatedUser = await _apiClient.put<User>(
        ApiEndpoints.usersUpdate(id),
        data: user.toJson(),
        parser: (data) => User.fromJson(data as Map<String, dynamic>),
      );

      return ApiSuccess(
        data: updatedUser,
        message: 'User updated successfully',
      );
    } on NotFoundException {
      return ApiError(message: 'User with ID $id not found', statusCode: 404);
    } on BadRequestException {
      return const ApiError(message: 'Invalid user data', statusCode: 400);
    } on TimeoutException {
      return const ApiError(message: 'Request timeout. Please try again.');
    } catch (e) {
      return ApiError(message: 'Failed to update user: ${e.toString()}');
    }
  }

  /// Delete user
  ///
  /// Returns: [ApiResponse] with [bool]
  Future<ApiResponse<bool>> deleteUser(int id) async {
    try {
      await _apiClient.delete<void>(
        ApiEndpoints.usersDelete(id),
        parser: (data) => data,
      );

      return const ApiSuccess(data: true, message: 'User deleted successfully');
    } on NotFoundException {
      return ApiError(message: 'User with ID $id not found', statusCode: 404);
    } on TimeoutException {
      return const ApiError(message: 'Request timeout. Please try again.');
    } catch (e) {
      return ApiError(message: 'Failed to delete user: ${e.toString()}');
    }
  }

  /// Search users by name
  /// Returns: [ApiResponse] with [User]
  Future<ApiResponse<List<User>>> searchUsers(String query) async {
    try {
      final users = await _apiClient.get<List<User>>(
        ApiEndpoints.users,
        queryParameters: {'name': query},
        parser: (data) {
          final List<dynamic> jsonList = data as List<dynamic>;
          return jsonList
              .map((json) => User.fromJson(json as Map<String, dynamic>))
              .toList();
        },
      );

      return ApiSuccess(data: users);
    } catch (e) {
      return ApiError(message: 'Failed to search users: ${e.toString()}');
    }
  }
}
