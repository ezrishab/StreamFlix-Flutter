import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../my_list/my_list_screen.dart';
import '../profiles/enhanced_profiles_screen.dart';
import '../notifications/notifications_screen.dart';
import '../coming_soon/coming_soon_screen.dart';

class EnhancedMoreScreen extends StatelessWidget {
  const EnhancedMoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileSection(context),
              const SizedBox(height: 20),
              _buildQuickActions(context),
              const SizedBox(height: 20),
              _buildSettingsSection(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileSection(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const EnhancedProfilesScreen()),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xFF2F2F2F), width: 1)),
        ),
        child: const Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Color(0xFFE50914),
              child: Text('R', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text('Rishab', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.streamflixWhite)),
            ),
            Icon(Icons.chevron_right, color: AppColors.streamflixLightGrey, size: 28),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildQuickAction(
            context,
            icon: Icons.list,
            label: 'My List',
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MyListScreen())),
          ),
          _buildQuickAction(
            context,
            icon: Icons.notifications_outlined,
            label: 'Notifications',
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NotificationsScreen())),
          ),
          _buildQuickAction(
            context,
            icon: Icons.download_outlined,
            label: 'Downloads',
            onTap: () {},
          ),
          _buildQuickAction(
            context,
            icon: Icons.calendar_today,
            label: 'Coming Soon',
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ComingSoonScreen())),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(BuildContext context, {required IconData icon, required String label, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.streamflixDarkGrey,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.streamflixLightGrey)),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    final settings = [
      {'icon': Icons.lock_outline, 'title': 'Account', 'subtitle': 'Membership, billing, security'},
      {'icon': Icons.help_outline, 'title': 'Help', 'subtitle': 'FAQ, contact us'},
      {'icon': Icons.question_answer_outlined, 'title': 'FAQ', 'subtitle': 'Common questions'},
      {'icon': Icons.privacy_tip_outlined, 'title': 'Privacy', 'subtitle': 'Data policy'},
      {'icon': Icons.description_outlined, 'title': 'Terms of Use', 'subtitle': 'Legal terms'},
      {'icon': Icons.language, 'title': 'Language', 'subtitle': 'English'},
      {'icon': Icons.info_outline, 'title': 'About', 'subtitle': 'StreamFlix v3.0.0'},
    ];

    return Column(
      children: settings.map((setting) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xFF2F2F2F), width: 0.5)),
        ),
        child: Row(
          children: [
            Icon(setting['icon'] as IconData, color: AppColors.streamflixWhite, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(setting['title'] as String, style: const TextStyle(fontSize: 14, color: AppColors.streamflixWhite)),
                  Text(setting['subtitle'] as String, style: const TextStyle(fontSize: 11, color: AppColors.streamflixLightGrey)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.streamflixLightGrey, size: 22),
          ],
        ),
      )).toList(),
    );
  }
}
