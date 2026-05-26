import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/main_tab_provider.dart';
import '../widgets/bottom_nav_shell.dart';
import 'cart_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  static const List<Widget> _screens = [
    HomeScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<MainTabProvider>(
      builder: (context, tabs, _) {
        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: Stack(
            children: [
              _screens[tabs.selectedIndex],
              BottomNavShell(
                selectedIndex: tabs.selectedIndex,
                onTap: tabs.selectTab,
              ),
            ],
          ),
        );
      },
    );
  }
}
