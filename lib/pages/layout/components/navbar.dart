import 'package:flutter/material.dart';

class NavBar extends StatefulWidget {
  final VoidCallback? onMenuTap;
  final VoidCallback? onRightMenuTap;
  final bool showMenuButton;

  const NavBar({
    super.key,
    this.onMenuTap,
    this.onRightMenuTap,
    this.showMenuButton = false,
  });

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      height: 70,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE5E7EB),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Mobile left menu button
          if (isMobile && widget.showMenuButton) ...[
            GestureDetector(
              onTap: widget.onMenuTap,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFE5E7EB),
                    width: 1,
                  ),
                ),
                child: const Icon(
                  Icons.menu,
                  color: Color(0xFF374151),
                  size: 20,
                ),
              ),
            ),
            const SizedBox(width: 16),
          ],
          // Left side - App Title
          Text(
            'GOGIVAM',
            style: TextStyle(
              fontSize: isMobile ? 20 : 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1F2937),
            ),
          ),
          const Spacer(),
          // Desktop view - show all items
          if (!isMobile) ...[
            // Search Field
            Container(
              width: 250,
              height: 40,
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
                    fontSize: 14,
                  ),
                  suffixIcon: Icon(
                    Icons.search,
                    color: Color(0xFF9CA3AF),
                    size: 20,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20),
            // News notification
            _buildNewsNotification(),
            const SizedBox(width: 20),
            // Language Flag
            _buildLanguageFlag(),
            const SizedBox(width: 20),
            // Username
            const Text(
              'donvex',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF374151),
              ),
            ),
            const SizedBox(width: 12),
            // Admin Avatar
            _buildAvatar(),
          ],
          // Mobile view - show only avatar and menu button
          if (isMobile) ...[
            _buildAvatar(),
            const SizedBox(width: 12),
            // Right Menu button
            GestureDetector(
              onTap: widget.onRightMenuTap,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFE5E7EB),
                    width: 1,
                  ),
                ),
                child: const Icon(
                  Icons.menu,
                  color: Color(0xFF374151),
                  size: 20,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNewsNotification() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          const SizedBox(width: 8),
          const Text(
            'You have ',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF374151),
            ),
          ),
          const Text(
            '21',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF10B981),
            ),
          ),
          const SizedBox(width: 4),
          const Text(
            ' news leads',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF374151),
            ),
          ),
          const Icon(
            Icons.notifications_outlined,
            size: 18,
            color: Color(0xFF6B7280),
          ),
        ],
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
