import 'package:flutter/material.dart';
import 'package:learn_flutter/pages/gojek/gojek_home_page.dart';
import 'package:provider/provider.dart';
import '../dashboard/dashboard_page.dart';
import '../settings/settings_page.dart';
import '../../providers/theme_provider.dart';

/// Main navigation dengan bottom navigation bar
/// Analoginya seperti Tab navigation di React dengan React Navigation
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    // List of pages untuk each tab
    final List<Widget> pages = [
      const GojekHomePage(),
      DashboardPage(themeProvider: themeProvider),
      SettingsPage(themeProvider: themeProvider),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Gojek'),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
