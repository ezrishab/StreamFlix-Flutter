import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../constants/app_colors.dart';
import '../../models/user_profile.dart';
import '../../providers/app_state.dart';

class EnhancedProfilesScreen extends ConsumerStatefulWidget {
  const EnhancedProfilesScreen({super.key});

  @override
  ConsumerState<EnhancedProfilesScreen> createState() => _EnhancedProfilesScreenState();
}

class _EnhancedProfilesScreenState extends ConsumerState<EnhancedProfilesScreen> {
  bool _isEditing = false;

  static const _avatarColors = [
    '#E50914', '#1F73B7', '#46D361', '#FF6B35',
    '#9C27B0', '#FFD700', '#00BCD4', '#FF5722',
  ];

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appStateProvider);

    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),
            Text(
              _isEditing ? 'Manage Profiles' : "Who's watching?",
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w600, color: AppColors.streamflixWhite),
            ),
            const SizedBox(height: 40),
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                padding: const EdgeInsets.symmetric(horizontal: 32),
                children: [
                  ...state.profiles.map((profile) => _buildProfileTile(profile)),
                  _buildAddProfileTile(),
                ],
              ),
            ),
            if (!_isEditing)
              GestureDetector(
                onTap: () => setState(() => _isEditing = true),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 40),
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.streamflixLightGrey, width: 1.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Manage Profiles',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.streamflixLightGrey, letterSpacing: 1),
                  ),
                ),
              ),
            if (_isEditing)
              GestureDetector(
                onTap: () => setState(() => _isEditing = false),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 40),
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTile(UserProfile profile) {
    return GestureDetector(
      onTap: () {
        if (_isEditing) {
          _showEditProfileSheet(profile);
        } else {
          ref.read(appStateProvider.notifier).selectProfile(profile);
          Navigator.of(context).pop();
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: _getColorFromHex(profile.avatarColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    profile.initials,
                    style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w700, color: Colors.white),
                  ),
                ),
              ),
              if (_isEditing)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.edit, color: Colors.black, size: 14),
                  ),
                ),
              if (profile.isKids)
                Positioned(
                  top: 4,
                  left: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: AppColors.badgeGreen,
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: const Text('KIDS', style: TextStyle(fontSize: 8, fontWeight: FontWeight.w700, color: Colors.white)),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            profile.name,
            style: const TextStyle(fontSize: 12, color: AppColors.streamflixLightGrey),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildAddProfileTile() {
    return GestureDetector(
      onTap: () => _showAddProfileSheet(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: AppColors.streamflixDarkGrey,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF444444), width: 2),
            ),
            child: const Center(
              child: Icon(Icons.add, color: AppColors.streamflixLightGrey, size: 40),
            ),
          ),
          const SizedBox(height: 8),
          const Text('Add Profile', style: TextStyle(fontSize: 12, color: AppColors.streamflixLightGrey)),
        ],
      ),
    );
  }

  void _showAddProfileSheet() {
    final nameController = TextEditingController();
    String selectedColor = _avatarColors.first;
    bool isKids = false;

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.streamflixDarkGrey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Add Profile', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.streamflixWhite)),
              const SizedBox(height: 20),
              Container(
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFF333333),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: TextField(
                  controller: nameController,
                  style: const TextStyle(color: AppColors.streamflixWhite),
                  decoration: const InputDecoration(
                    hintText: 'Profile name',
                    hintStyle: TextStyle(color: AppColors.streamflixLightGrey),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Avatar Color', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.streamflixWhite)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: _avatarColors.map((c) {
                  final isSelected = selectedColor == c;
                  return GestureDetector(
                    onTap: () => setModalState(() => selectedColor = c),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _getColorFromHex(c),
                        shape: BoxShape.circle,
                        border: isSelected ? Border.all(color: Colors.white, width: 3) : null,
                      ),
                      child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 18) : null,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Text('Kids Profile', style: TextStyle(fontSize: 14, color: AppColors.streamflixWhite)),
                  const Spacer(),
                  Switch(
                    value: isKids,
                    onChanged: (v) => setModalState(() => isKids = v),
                    activeThumbColor: AppColors.streamflixRed,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (nameController.text.isNotEmpty) {
                    ref.read(appStateProvider.notifier).addProfile(UserProfile(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: nameController.text,
                      avatarColor: selectedColor,
                      initials: nameController.text[0].toUpperCase(),
                      isKids: isKids,
                    ));
                    Navigator.of(context).pop();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.streamflixRed,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Create', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditProfileSheet(UserProfile profile) {
    final nameController = TextEditingController(text: profile.name);
    String selectedColor = profile.avatarColor;
    bool isKids = profile.isKids;

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.streamflixDarkGrey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Edit Profile', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.streamflixWhite)),
                  GestureDetector(
                    onTap: () {
                      ref.read(appStateProvider.notifier).removeProfile(profile.id);
                      Navigator.of(context).pop();
                    },
                    child: const Icon(Icons.delete, color: AppColors.streamflixRed, size: 24),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFF333333),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: TextField(
                  controller: nameController,
                  style: const TextStyle(color: AppColors.streamflixWhite),
                  decoration: const InputDecoration(
                    hintText: 'Profile name',
                    hintStyle: TextStyle(color: AppColors.streamflixLightGrey),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Avatar Color', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.streamflixWhite)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                children: _avatarColors.map((c) {
                  final isSelected = selectedColor == c;
                  return GestureDetector(
                    onTap: () => setModalState(() => selectedColor = c),
                    child: Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: _getColorFromHex(c),
                        shape: BoxShape.circle,
                        border: isSelected ? Border.all(color: Colors.white, width: 3) : null,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Text('Kids Profile', style: TextStyle(fontSize: 14, color: AppColors.streamflixWhite)),
                  const Spacer(),
                  Switch(value: isKids, onChanged: (v) => setModalState(() => isKids = v), activeThumbColor: AppColors.streamflixRed),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  ref.read(appStateProvider.notifier).updateProfile(profile.copyWith(
                    name: nameController.text,
                    avatarColor: selectedColor,
                    initials: nameController.text.isNotEmpty ? nameController.text[0].toUpperCase() : '?',
                    isKids: isKids,
                  ));
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.streamflixRed, padding: const EdgeInsets.symmetric(vertical: 14)),
                child: const Text('Save', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getColorFromHex(String hex) {
    try {
      return Color(int.parse(hex.replaceFirst('#', '0xFF')));
    } catch (_) {
      return AppColors.streamflixRed;
    }
  }
}
