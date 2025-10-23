# Flutter API Best Practice - Quick Start Guide

## ✅ Apa yang Sudah Dibuat?

### 1. **Core Network Layer**

- ✅ `ApiClient` - Type-safe HTTP client dengan Dio
- ✅ `ApiEndpoints` - Centralized API URLs
- ✅ `ApiResponse` - Type-safe response wrapper (Success, Loading, Error)

### 2. **Models**

- ✅ `User` model dengan JSON serialization
- ✅ Auto-generated code dengan `build_runner`
- ✅ Immutable dengan `copyWith()` method
- ✅ Equality dengan `Equatable`

### 3. **Repository Pattern**

- ✅ `UserRepository` dengan error handling
- ✅ Type-safe API calls
- ✅ Centralized business logic

### 4. **State Management**

- ✅ `UserProvider` dengan `ChangeNotifier`
- ✅ Type-safe state dengan `ApiResponse`
- ✅ `ThemeProvider` untuk theme management

### 5. **Documentation**

- ✅ Comprehensive API documentation
- ✅ Usage examples
- ✅ Error handling guide

---

## 🚀 Next Steps

### 1. Create Users Page

```dart
// lib/pages/users/users_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<UserProvider>().fetchUsers(),
          ),
        ],
      ),
      body: Consumer<UserProvider>(
        builder: (context, userProvider, _) {
          return userProvider.usersResponse.when(
            success: (users) => ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(user.name[0]),
                  ),
                  title: Text(user.name),
                  subtitle: Text(user.email),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      userProvider.deleteUser(user.id);
                    },
                  ),
                );
              },
            ),
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            error: (message) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: $message'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<UserProvider>().fetchUsers();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
```

### 2. Add Route to app.dart

```dart
routes: {
  '/': (context) => const DashboardPage(),
  '/settings': (context) => const SettingsPage(),
  '/users': (context) => const UsersPage(), // Add this
},
```

### 3. Add Navigation from Dashboard

Di `dashboard_page.dart`, tambahkan card untuk API demo:

```dart
_buildActionButton(
  context,
  icon: Icons.api,
  label: 'API Demo',
  onTap: () {
    Navigator.pushNamed(context, '/users');
  },
),
```

---

## 📝 Usage Examples

### 1. Fetch Data

```dart
context.read<UserProvider>().fetchUsers();
```

### 2. Create Data

```dart
final newUser = User(
  id: 0,
  name: 'John Doe',
  username: 'johndoe',
  email: 'john@example.com',
);

final success = await context.read<UserProvider>().createUser(newUser);
if (success) {
  // Show success message
}
```

### 3. Update Data

```dart
final updatedUser = existingUser.copyWith(name: 'Jane Doe');
await context.read<UserProvider>().updateUser(existingUser.id, updatedUser);
```

### 4. Delete Data

```dart
await context.read<UserProvider>().deleteUser(userId);
```

### 5. Handle States in UI

```dart
Consumer<UserProvider>(
  builder: (context, provider, _) {
    return provider.usersResponse.when(
      success: (data) => YourSuccessWidget(data),
      loading: () => CircularProgressIndicator(),
      error: (message) => ErrorWidget(message),
    );
  },
)
```

---

## 🔑 Key Features

### Type Safety

```dart
// ✅ Type-safe API calls
Future<ApiResponse<List<User>>> getUsers() async {
  return await _apiClient.get<List<User>>(
    ApiEndpoints.users,
    parser: (data) => (data as List)
        .map((json) => User.fromJson(json))
        .toList(),
  );
}
```

### Error Handling

```dart
// ✅ Automatic error handling
try {
  final users = await repository.getUsers();
} on UnauthorizedException {
  // Handle 401
} on NotFoundException {
  // Handle 404
} on TimeoutException {
  // Handle timeout
}
```

### State Pattern Matching

```dart
// ✅ Exhaustive state handling
response.when(
  success: (data) => handleSuccess(data),
  loading: () => showLoading(),
  error: (message) => showError(message),
);
```

---

## 🛠️ Commands

### Generate Code

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Watch Mode (Auto-regenerate)

```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Clean Build

```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Run App

```bash
flutter run
```

### Analyze Code

```bash
flutter analyze
```

---

## 📁 Project Structure

```
lib/
├── core/
│   └── network/
│       ├── api_client.dart          # ✅ HTTP client
│       ├── api_endpoints.dart       # ✅ API URLs
│       └── api_response.dart        # ✅ Response wrapper
├── models/
│   ├── user_model.dart              # ✅ User model
│   └── user_model.g.dart            # ✅ Generated code
├── repositories/
│   └── user_repository.dart         # ✅ Business logic
├── providers/
│   ├── theme_provider.dart          # ✅ Theme state
│   └── user_provider.dart           # ✅ User state
└── pages/
    ├── dashboard/
    ├── settings/
    └── users/                       # 🔜 TODO: Create this
        └── users_page.dart
```

---

## 🎯 Benefits

1. **Type Safety** - Compile-time type checking
2. **Scalability** - Easy to add new endpoints
3. **Maintainability** - Clean separation of concerns
4. **Testability** - Easy to mock and test
5. **Developer Experience** - Clear patterns and conventions
6. **Error Handling** - Centralized and type-safe
7. **Code Generation** - Less boilerplate code

---

## 📚 Read More

Baca `API_DOCS.md` untuk documentation lengkap tentang:

- Architecture details
- Adding new endpoints
- Testing strategies
- Environment configuration
- Contributing guidelines

---

## ✨ Next Features to Implement

- [ ] Create Users Page UI
- [ ] Add form for Create/Update user
- [ ] Add search functionality
- [ ] Add pagination
- [ ] Add caching layer
- [ ] Add offline support
- [ ] Add unit tests
- [ ] Add integration tests

---

Sekarang Anda punya **production-ready** API integration dengan type safety! 🚀
