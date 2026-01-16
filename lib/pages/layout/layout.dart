import 'package:flutter/material.dart';
import 'components/navbar.dart';

class AppLayout extends StatelessWidget {
  final Widget child;

  const AppLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // Navbar
          const NavBar(),
          // Main content area
          Expanded(
            child: child,
          ),
        ],
      ),
    );
  }
}
