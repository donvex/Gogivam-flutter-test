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
  bool _isRightMenuOpen = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _toggleSideMenu() {
    setState(() {
      _isSideMenuOpen = !_isSideMenuOpen;
      // Close right menu if open
      if (_isRightMenuOpen) {
        _isRightMenuOpen = false;
      }
    });
  }

  void _closeSideMenu() {
    setState(() {
      _isSideMenuOpen = false;
    });
  }

  void _toggleRightMenu() {
    setState(() {
      _isRightMenuOpen = !_isRightMenuOpen;
      // Close side menu if open
      if (_isSideMenuOpen) {
        _isSideMenuOpen = false;
      }
    });
  }

  void _closeRightMenu() {
    setState(() {
      _isRightMenuOpen = false;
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
                child: GestureDetector(
                  // Add swipe gesture detection for mobile
                  onHorizontalDragStart: isMobile
                      ? (details) {
                          // Track starting position for swipe detection
                        }
                      : null,
                  onHorizontalDragUpdate: isMobile
                      ? (details) {
                          final screenWidth = MediaQuery.of(context).size.width;

                          // Detect swipe from left edge to right (open left menu)
                          if (details.primaryDelta! > 3 &&
                              details.globalPosition.dx < 50 &&
                              !_isSideMenuOpen &&
                              !_isRightMenuOpen) {
                            _toggleSideMenu();
                          }
                          // Detect swipe from right edge to left (open right menu)
                          else if (details.primaryDelta! < -3 &&
                              details.globalPosition.dx > screenWidth - 50 &&
                              !_isRightMenuOpen &&
                              !_isSideMenuOpen) {
                            _toggleRightMenu();
                          }
                          // Detect swipe from right to left when left menu is open (close left menu)
                          else if (details.primaryDelta! < -3 &&
                              _isSideMenuOpen) {
                            _closeSideMenu();
                          }
                          // Detect swipe from left to right when right menu is open (close right menu)
                          else if (details.primaryDelta! > 3 &&
                              _isRightMenuOpen) {
                            _closeRightMenu();
                          }
                        }
                      : null,
                  onHorizontalDragEnd: isMobile
                      ? (details) {
                          // Handle drag end - velocity-based actions
                          final velocity = details.velocity.pixelsPerSecond.dx;

                          // Fast swipe right - open left menu or close right menu
                          if (velocity > 500) {
                            if (_isRightMenuOpen) {
                              _closeRightMenu();
                            } else if (!_isSideMenuOpen) {
                              _toggleSideMenu();
                            }
                          }
                          // Fast swipe left - open right menu or close left menu
                          else if (velocity < -500) {
                            if (_isSideMenuOpen) {
                              _closeSideMenu();
                            } else if (!_isRightMenuOpen) {
                              _toggleRightMenu();
                            }
                          }
                        }
                      : null,
                  child: Column(
                    children: [
                      // Navbar with menu button for mobile
                      NavBar(
                        onMenuTap: isMobile ? _toggleSideMenu : null,
                        onRightMenuTap: isMobile ? _toggleRightMenu : null,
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
              ),
            ],
          ),
          // Mobile overlay for both menus
          if (isMobile && (_isSideMenuOpen || _isRightMenuOpen))
            Positioned.fill(
              child: GestureDetector(
                onTap: _isSideMenuOpen ? _closeSideMenu : _closeRightMenu,
                child: Container(
                  color: Colors.black.withOpacity(0.5),
                ),
              ),
            ),
          // Mobile left sidebar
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
          // Mobile right menu
          if (isMobile)
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              top: 70, // Start below navbar
              right: _isRightMenuOpen ? 0 : -300,
              bottom: 0,
              child: _buildRightMenu(),
            ),
        ],
      ),
    );
  }

  Widget _buildRightMenu() {
    return Container(
      width: 300,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 20,
            offset: Offset(-5, 0),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with close button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Menu',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  GestureDetector(
                    onTap: _closeRightMenu,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 18,
                        color: Color(0xFF374151),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // User info section
              Row(
                children: [
                  _buildAvatar(),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'donvex',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      Text(
                        'Administrator',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),
              const Divider(color: Color(0xFFE5E7EB)),
              const SizedBox(height: 24),

              // Search section
              Container(
                width: double.infinity,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  border: Border.all(
                    color: const Color(0xFFE5E7EB),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Search...',
                    hintStyle: TextStyle(
                      color: Color(0xFF9CA3AF),
                      fontSize: 16,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Color(0xFF9CA3AF),
                      size: 20,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // News notification section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFE5E7EB),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.notifications_outlined,
                          size: 20,
                          color: Color(0xFF6B7280),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Notifications',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF374151),
                        ),
                        children: [
                          TextSpan(text: 'You have '),
                          TextSpan(
                            text: '21',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF10B981),
                            ),
                          ),
                          TextSpan(text: ' news leads'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Language section
              Row(
                children: [
                  _buildLanguageFlag(),
                  const SizedBox(width: 12),
                  const Text(
                    'English',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF374151),
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.keyboard_arrow_right,
                    color: Color(0xFF9CA3AF),
                  ),
                ],
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageFlag() {
    return Container(
      width: 32,
      height: 24,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(3),
        child: Container(
          color: const Color(0xFF1E40AF),
          child: const Center(
            child: Text(
              'EN',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 2,
        ),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/avatar.png',
          width: 36,
          height: 36,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: 36,
              height: 36,
              color: const Color(0xFFF3F4F6),
              child: const Icon(
                Icons.person,
                size: 20,
                color: Color(0xFF9CA3AF),
              ),
            );
          },
        ),
      ),
    );
  }
}
