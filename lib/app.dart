import 'package:flutter/material.dart';
import 'package:learn_flutter/pages/gojek/gojek_home_page.dart';
import 'package:provider/provider.dart';
import 'theme/theme.dart';
import 'pages/home/home_page.dart';
import 'pages/dashboard/dashboard_page.dart';
import 'pages/settings/settings_page.dart';
import 'pages/navigation/main_navigation.dart';
import 'providers/theme_provider.dart';
import 'providers/floating_promo_provider.dart';
import 'widgets/draggable_floating_promo.dart';

/// Root widget aplikasi
/// Menggunakan MultiProvider untuk global state management
/// Floating widget diletakkan di level root agar muncul di semua halaman
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ThemeProvider _themeProvider = ThemeProvider();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _themeProvider),
        ChangeNotifierProvider(create: (_) => FloatingPromoProvider()),
      ],
      child: AnimatedBuilder(
        animation: _themeProvider,
        builder: (context, child) {
          return MaterialApp(
            title: 'Gojek Clone',
            debugShowCheckedModeBanner: false,

            // Theme Configuration
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: _themeProvider.themeMode,

            // Home Page - Gojek Clone
            home: const AppWithFloatingWidget(),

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
              '/gojek': (context) => const GojekHomePage(),
            },
          );
        },
      ),
    );
  }
}

/// Wrapper widget yang menampung floating widget
/// Menggunakan Stack agar floating widget bisa muncul di atas semua konten
class AppWithFloatingWidget extends StatelessWidget {
  const AppWithFloatingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main content - Bottom Navigation dengan semua pages
        const MainNavigation(),

        // Floating draggable promo widget
        // Widget ini akan muncul di semua halaman karena ada di root level
        const DraggableFloatingPromo(),
      ],
    );
  }
}
