# API Integration - Best Practice Guide

## 📋 Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Getting Started](#getting-started)
- [Code Generation](#code-generation)
- [Usage Examples](#usage-examples)
- [Error Handling](#error-handling)
- [Testing](#testing)

---

## 🎯 Overview

Project ini menggunakan **Repository Pattern** dengan **Type-Safe API** implementation untuk memastikan code quality dan maintainability.

### Key Features:

- ✅ **Type-Safe**: Semua API calls type-safe dengan generics
- ✅ **Error Handling**: Centralized error handling dengan custom exceptions
- ✅ **State Management**: Provider pattern dengan ApiResponse wrapper
- ✅ **JSON Serialization**: Auto-generated dengan json_serializable
- ✅ **Logging**: Pretty dio logger untuk debugging
- ✅ **Interceptors**: Auth & error interceptors

---

## 🏗️ Architecture

```
lib/
├── core/
│   └── network/
│       ├── api_client.dart          # HTTP client (Dio wrapper)
│       ├── api_endpoints.dart       # API URLs
│       └── api_response.dart        # Response wrapper
├── models/
│   ├── user_model.dart              # Data models
│   └── user_model.g.dart            # Generated code
├── repositories/
│   └── user_repository.dart         # Business logic
├── providers/
│   ├── theme_provider.dart          # Theme state
│   └── user_provider.dart           # User state
└── pages/
    └── users/
        └── users_page.dart          # UI
```

---

## 🚀 Getting Started

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Run Code Generation

```bash
# Generate JSON serialization code
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode (auto-regenerate on changes)
flutter pub run build_runner watch --delete-conflicting-outputs
```

### 3. Run the App

```bash
flutter run
```

---

## 🔧 Code Generation

### Generate Model

Create model dengan `@JsonSerializable()` annotation:

```dart
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class User {
  final int id;
  final String name;

  User({required this.id, required this.name});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
```

Run generation:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 💡 Usage Examples

### 1. Fetch Users

```dart
// In StatefulWidget
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    context.read<UserProvider>().fetchUsers();
  });
}

// In Widget
Consumer<UserProvider>(
  builder: (context, userProvider, child) {
    return userProvider.usersResponse.when(
      success: (users) => ListView.builder(...),
      loading: () => CircularProgressIndicator(),
      error: (message) => Text('Error: $message'),
    );
  },
),
```

### 2. Create User

```dart
final newUser = User(
  id: 0,
  name: 'John Doe',
  username: 'johndoe',
  email: 'john@example.com',
);

final success = await context.read<UserProvider>().createUser(newUser);

if (success) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('User created successfully')),
  );
}
```

### 3. Update User

```dart
final updatedUser = existingUser.copyWith(name: 'Jane Doe');

final success = await context.read<UserProvider>().updateUser(
  existingUser.id,
  updatedUser,
);
```

### 4. Delete User

```dart
final success = await context.read<UserProvider>().deleteUser(userId);
```

### 5. Search Users

```dart
await context.read<UserProvider>().searchUsers('John');
```

---

## ⚠️ Error Handling

### Built-in Exceptions

- `TimeoutException` - Request timeout
- `NetworkException` - Network error
- `BadRequestException` - 400 error
- `UnauthorizedException` - 401 error
- `ForbiddenException` - 403 error
- `NotFoundException` - 404 error
- `ServerException` - 5xx errors
- `UnknownException` - Unknown errors

### Handling Errors in UI

```dart
userProvider.usersResponse.when(
  success: (users) => YourSuccessWidget(),
  loading: () => CircularProgressIndicator(),
  error: (message) {
    // Show error dialog or snackbar
    return ErrorWidget(message: message);
  },
);
```

---

## 🧪 Testing

### Unit Test Repository

```dart
void main() {
  group('UserRepository', () {
    late UserRepository repository;
    late MockApiClient mockClient;

    setUp(() {
      mockClient = MockApiClient();
      repository = UserRepository(apiClient: mockClient);
    });

    test('getUsers returns success', () async {
      // Arrange
      when(() => mockClient.get<List<User>>(...))
          .thenAnswer((_) async => [User(...)]);

      // Act
      final result = await repository.getUsers();

      // Assert
      expect(result.isSuccess, true);
      expect(result.dataOrNull, isNotEmpty);
    });
  });
}
```

---

## 📝 Adding New Endpoint

### 1. Add Endpoint to `api_endpoints.dart`

```dart
class ApiEndpoints {
  static const String posts = '/posts';
  static String postById(int id) => '/posts/$id';
}
```

### 2. Create Model

```dart
@JsonSerializable()
class Post {
  final int id;
  final String title;

  Post({required this.id, required this.title});

  factory Post.fromJson(Map<String, dynamic> json) => _$PostFromJson(json);
  Map<String, dynamic> toJson() => _$PostToJson(this);
}
```

### 3. Create Repository

```dart
class PostRepository {
  final ApiClient _apiClient = ApiClient();

  Future<ApiResponse<List<Post>>> getPosts() async {
    try {
      final posts = await _apiClient.get<List<Post>>(
        ApiEndpoints.posts,
        parser: (data) => (data as List)
            .map((json) => Post.fromJson(json))
            .toList(),
      );
      return ApiSuccess(data: posts);
    } catch (e) {
      return ApiError(message: e.toString());
    }
  }
}
```

### 4. Create Provider

```dart
class PostProvider with ChangeNotifier {
  final PostRepository _repository = PostRepository();
  ApiResponse<List<Post>> _postsResponse = const ApiLoading();

  ApiResponse<List<Post>> get postsResponse => _postsResponse;

  Future<void> fetchPosts() async {
    _postsResponse = const ApiLoading();
    notifyListeners();

    _postsResponse = await _repository.getPosts();
    notifyListeners();
  }
}
```

### 5. Register Provider in `main.dart`

```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => ThemeProvider()),
    ChangeNotifierProvider(create: (_) => UserProvider()),
    ChangeNotifierProvider(create: (_) => PostProvider()), // New
  ],
  child: const MyApp(),
),
```

---

## 🔑 Environment Variables

Untuk multiple environments (dev, staging, prod):

```dart
// lib/core/config/environment.dart
enum Environment { dev, staging, prod }

class AppConfig {
  static Environment env = Environment.dev;

  static String get baseUrl {
    switch (env) {
      case Environment.dev:
        return 'https://dev-api.example.com';
      case Environment.staging:
        return 'https://staging-api.example.com';
      case Environment.prod:
        return 'https://api.example.com';
    }
  }
}
```

---

## 📚 Additional Resources

- [Dio Documentation](https://pub.dev/packages/dio)
- [Provider Documentation](https://pub.dev/packages/provider)
- [JSON Serialization](https://pub.dev/packages/json_serializable)
- [Flutter Best Practices](https://flutter.dev/docs/development/best-practices)

---

## 🤝 Contributing

1. Create new branch: `git checkout -b feature/new-feature`
2. Make changes and test
3. Run code generation: `flutter pub run build_runner build`
4. Run tests: `flutter test`
5. Commit: `git commit -m "Add new feature"`
6. Push: `git push origin feature/new-feature`
7. Create Pull Request

---

## 📄 License

This project is for learning purposes.
