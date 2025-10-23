import 'package:flutter/material.dart';
import 'theme/theme.dart';
import 'pages/home/home_page.dart';
import 'pages/dashboard/dashboard_page.dart';
import 'pages/settings/settings_page.dart';
import 'providers/theme_provider.dart';

/// Root widget aplikasi
/// Hanya berisi konfigurasi MaterialApp dan routing
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ThemeProvider _themeProvider = ThemeProvider();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _themeProvider,
      builder: (context, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          debugShowCheckedModeBanner: false,

          // Theme Configuration
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _themeProvider.themeMode,

          // Home Page
          home: DashboardPage(themeProvider: _themeProvider),

          // Named Routes
          routes: {
            '/home': (context) => HomePage(
              onToggleTheme: _themeProvider.toggleTheme,
              isDarkMode: _themeProvider.isDarkMode,
            ),
            '/dashboard': (context) =>
                DashboardPage(themeProvider: _themeProvider),
            '/settings': (context) =>
                SettingsPage(themeProvider: _themeProvider),
          },
        );
      },
    );
  }
}
