import 'package:flutter/material.dart';

class SideMenu extends StatefulWidget {
  final VoidCallback? onClose;
  final bool isMobile;

  const SideMenu({
    super.key,
    this.onClose,
    this.isMobile = false,
  });

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  String selectedItem = 'Dashboard';

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      height: widget.isMobile ? MediaQuery.of(context).size.height : null,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 8,
            offset: Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Sidebar Header
          Container(
            height: 80,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Center(
                    child: Image.asset(
                      'assets/logo.jpeg',
                      height: 50,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                // Close button for mobile
                if (widget.isMobile && widget.onClose != null)
                  GestureDetector(
                    onTap: widget.onClose,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _buildMenuItem(
                  icon: Icons.dashboard_outlined,
                  title: 'Dashboard',
                  isSelected: selectedItem == 'Dashboard',
                  onTap: () => _selectItem('Dashboard'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? const Color(0xFF4F46E5) : const Color(0xFF6B7280),
          size: 20,
        ),
        title: Text(
          title,
          style: TextStyle(
            color:
                isSelected ? const Color(0xFF4F46E5) : const Color(0xFF374151),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            fontSize: 14,
          ),
        ),
        selected: isSelected,
        selectedColor: const Color(0xFF4F46E5),
        selectedTileColor: const Color(0xFFF3F4F6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        onTap: onTap,
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }

  void _selectItem(String item) {
    setState(() {
      selectedItem = item;
    });

    // Close mobile menu when item is selected
    if (widget.isMobile && widget.onClose != null) {
      widget.onClose!();
    }

    // Handle navigation here
    switch (item) {
      case 'Dashboard':
        // Navigate to dashboard or update current view
        break;
      default:
        break;
    }
  }
}
