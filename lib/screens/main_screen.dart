import 'package:flutter/material.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const MainScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomeScreen(
        onToggleTheme: widget.onToggleTheme,
        isDarkMode: widget.isDarkMode,
      ),
      const Center(child: Text("Refer a Friend")),
      const Center(child: Text("Customer Support")),
      const Center(child: Text("Profile (Me)")),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = widget.isDarkMode;

    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: theme.scaffoldBackgroundColor,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: isDark ? Colors.grey[400] : Colors.grey,
        showUnselectedLabels: true,
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
        items: [
          _buildNavItem(Icons.home, "Home", 0),
          _buildNavItem(Icons.card_giftcard, "Refer", 1),
          _buildNavItem(Icons.support_agent, "Support", 2),
          _buildNavItem(Icons.person, "Me", 3),
        ],
      ),
    );
  }

  /// 🔹 Helper for popping animation effect
  BottomNavigationBarItem _buildNavItem(IconData icon, String label, int index) {
    final bool isActive = _selectedIndex == index;
    return BottomNavigationBarItem(
      icon: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutBack,
        padding: EdgeInsets.all(isActive ? 6 : 0),
        decoration: BoxDecoration(
          color: isActive ? Colors.blueAccent.withOpacity(0.2) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: isActive ? 30 : 24, // grow when active
        ),
      ),
      label: label,
    );
  }
}
