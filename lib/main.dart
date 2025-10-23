import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'providers/theme_provider.dart';
import 'providers/user_provider.dart';

/// Entry point aplikasi
/// Setup providers dan konfigurasi awal
void main() {
  // TODO: Tambahkan konfigurasi awal di sini jika diperlukan
  // - Initialize Firebase
  // - Setup error reporting (Sentry, Crashlytics)
  // - Setup local storage
  // - etc.

  runApp(
    // MultiProvider untuk register semua providers
    MultiProvider(
      providers: [
        // Theme Provider
        ChangeNotifierProvider(create: (_) => ThemeProvider()),

        // User Provider
        ChangeNotifierProvider(create: (_) => UserProvider()),

        // TODO: Add more providers here
      ],
      child: const MyApp(),
    ),
  );
}
