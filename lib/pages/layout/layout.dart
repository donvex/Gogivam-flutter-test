import 'package:flutter/material.dart';
import 'components/navbar.dart';
import 'components/side_manu.dart';

class AppLayout extends StatefulWidget {
  final Widget child;

  const AppLayout({super.key, required this.child});

  @override
  State<AppLayout> createState() => _AppLayoutState();
}

class _AppLayoutState extends State<AppLayout> {
  bool _isSideMenuOpen = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _toggleSideMenu() {
    setState(() {
      _isSideMenuOpen = !_isSideMenuOpen;
    });
  }

  void _closeSideMenu() {
    setState(() {
      _isSideMenuOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.grey.withOpacity(0.05),
      body: Stack(
        children: [
          Row(
            children: [
              // Desktop Sidebar - Always visible on desktop
              if (!isMobile) const SideMenu(),
              // Main content area
              Expanded(
                child: Column(
                  children: [
                    // Navbar with menu button for mobile
                    NavBar(
                      onMenuTap: isMobile ? _toggleSideMenu : null,
                      showMenuButton: isMobile,
                    ),
                    // Content area
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.3),
                        ),
                        padding: EdgeInsets.all(isMobile ? 16 : 24),
                        child: widget.child,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Mobile overlay
          if (isMobile && _isSideMenuOpen)
            Positioned.fill(
              child: GestureDetector(
                onTap: _closeSideMenu,
                child: Container(
                  color: Colors.black.withOpacity(0.5),
                ),
              ),
            ),
          // Mobile sidebar
          if (isMobile)
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              top: 0,
              left: _isSideMenuOpen ? 0 : -250,
              bottom: 0,
              child: SideMenu(
                onClose: _closeSideMenu,
                isMobile: true,
              ),
            ),
        ],
      ),
    );
  }
}
