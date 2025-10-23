import 'package:flutter/material.dart';
import '../core/network/api_response.dart';
import '../models/user_model.dart';
import '../repositories/user_repository.dart';

/// User Provider - State management untuk User data
/// Menggunakan ChangeNotifier pattern dengan type-safe API response
class UserProvider with ChangeNotifier {
  final UserRepository _repository;

  UserProvider({UserRepository? repository})
    : _repository = repository ?? UserRepository();

  // State
  ApiResponse<List<User>> _usersResponse = const ApiLoading();
  ApiResponse<User>? _selectedUserResponse;

  // Getters
  ApiResponse<List<User>> get usersResponse => _usersResponse;
  ApiResponse<User>? get selectedUserResponse => _selectedUserResponse;

  // Convenience getters
  List<User> get users => _usersResponse.dataOrNull ?? [];
  User? get selectedUser => _selectedUserResponse?.dataOrNull;
  bool get isLoading => _usersResponse.isLoading;
  String? get error => _usersResponse.errorOrNull;

  /// Fetch all users
  Future<void> fetchUsers() async {
    _usersResponse = const ApiLoading();
    notifyListeners();

    _usersResponse = await _repository.getUsers();
    notifyListeners();
  }

  /// Fetch user by ID
  Future<void> fetchUserById(int id) async {
    _selectedUserResponse = const ApiLoading();
    notifyListeners();

    _selectedUserResponse = await _repository.getUserById(id);
    notifyListeners();
  }

  /// Create new user
  Future<bool> createUser(User user) async {
    final response = await _repository.createUser(user);

    if (response.isSuccess) {
      // Refresh list setelah create
      await fetchUsers();
      return true;
    } else {
      // Set error jika gagal
      _usersResponse = ApiError(
        message: response.errorOrNull ?? 'Failed to create user',
      );
      notifyListeners();
      return false;
    }
  }

  /// Update user
  Future<bool> updateUser(int id, User user) async {
    final response = await _repository.updateUser(id, user);

    if (response.isSuccess) {
      // Update local list
      final updatedUser = response.dataOrNull;
      if (updatedUser != null) {
        final currentUsers = users;
        final index = currentUsers.indexWhere((u) => u.id == id);
        if (index != -1) {
          currentUsers[index] = updatedUser;
          _usersResponse = ApiSuccess(data: currentUsers);
          notifyListeners();
        }
      }
      return true;
    } else {
      _usersResponse = ApiError(
        message: response.errorOrNull ?? 'Failed to update user',
      );
      notifyListeners();
      return false;
    }
  }

  /// Delete user
  Future<bool> deleteUser(int id) async {
    final response = await _repository.deleteUser(id);

    if (response.isSuccess) {
      // Remove from local list
      final currentUsers = users;
      currentUsers.removeWhere((u) => u.id == id);
      _usersResponse = ApiSuccess(data: currentUsers);
      notifyListeners();
      return true;
    } else {
      _usersResponse = ApiError(
        message: response.errorOrNull ?? 'Failed to delete user',
      );
      notifyListeners();
      return false;
    }
  }

  /// Search users
  Future<void> searchUsers(String query) async {
    if (query.isEmpty) {
      await fetchUsers();
      return;
    }

    _usersResponse = const ApiLoading();
    notifyListeners();

    _usersResponse = await _repository.searchUsers(query);
    notifyListeners();
  }

  /// Clear selected user
  void clearSelectedUser() {
    _selectedUserResponse = null;
    notifyListeners();
  }

  /// Reset state
  void reset() {
    _usersResponse = const ApiLoading();
    _selectedUserResponse = null;
    notifyListeners();
  }
}
