import 'package:flutter/material.dart';
import 'components/navbar.dart';
import 'components/side_manu.dart';

class AppLayout extends StatelessWidget {
  final Widget child;

  const AppLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Row(
        children: [
          // Sidebar - Full height
          const SideMenu(),
          // Main content area
          Expanded(
            child: Column(
              children: [
                // Navbar
                const NavBar(),
                // Content area
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
