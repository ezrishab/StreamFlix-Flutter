import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../screens/home/enhanced_home_screen.dart';
import '../screens/search/enhanced_search_screen.dart';
import '../screens/downloads_screen.dart';
import '../screens/more/enhanced_more_screen.dart';

class EnhancedMainNavigation extends StatefulWidget {
  const EnhancedMainNavigation({super.key});

  @override
  State<EnhancedMainNavigation> createState() => _EnhancedMainNavigationState();
}

class _EnhancedMainNavigationState extends State<EnhancedMainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    EnhancedHomeScreen(),
    EnhancedSearchScreen(),
    DownloadsScreen(),
    EnhancedMoreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;

    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: isDesktop ? _buildDesktopLayout() : _buildMobileLayout(),
      bottomNavigationBar: isDesktop ? null : _buildBottomNav(),
    );
  }

  Widget _buildMobileLayout() {
    return IndexedStack(
      index: _currentIndex,
      children: _screens,
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        _buildSideNav(),
        Expanded(
          child: IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),
        ),
      ],
    );
  }

  Widget _buildSideNav() {
    return Container(
      width: 72,
      color: AppColors.streamflixBlack,
      child: Column(
        children: [
          const SizedBox(height: 20),
          ...List.generate(4, (i) {
            final icons = [Icons.home, Icons.search, Icons.download_rounded, Icons.menu];
            final labels = ['Home', 'Search', 'Downloads', 'More'];
            final isSelected = _currentIndex == i;
            return _buildSideNavItem(i, icons[i], labels[i], isSelected);
          }),
        ],
      ),
    );
  }

  Widget _buildSideNavItem(int index, IconData icon, String label, bool isSelected) {
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : AppColors.streamflixLightGrey,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? Colors.white : AppColors.streamflixLightGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.transparent, AppColors.pureBlack],
          stops: [0.0, 0.3],
        ),
      ),
      child: SafeArea(
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.home, 'Home'),
              _buildNavItem(1, Icons.search, 'Search'),
              _buildNavItem(2, Icons.download_rounded, 'Downloads'),
              _buildNavItem(3, Icons.menu, 'More'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : AppColors.streamflixLightGrey,
              size: 24,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? Colors.white : AppColors.streamflixLightGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
