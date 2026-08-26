import 'package:flutter/material.dart';

class Profile {
  final String id;
  final String name;
  final String avatarColor;
  final String initials;
  final bool isKids;

  const Profile({
    required this.id,
    required this.name,
    this.avatarColor = '#E50914',
    this.initials = '',
    this.isKids = false,
  });
}

class ProfileProvider extends ChangeNotifier {
  final List<Profile> _profiles = [
    const Profile(id: '1', name: 'Rishab', avatarColor: '#E50914', initials: 'R'),
    const Profile(id: '2', name: 'User 2', avatarColor: '#1CE783', initials: 'U'),
    const Profile(id: '3', name: 'Kids', avatarColor: '#3B82F6', initials: 'K', isKids: true),
  ];

  Profile? _currentProfile;
  bool _hasSelectedProfile = false;

  List<Profile> get profiles => _profiles;
  Profile? get currentProfile => _currentProfile;
  bool get hasSelectedProfile => _hasSelectedProfile;

  void selectProfile(Profile profile) {
    _currentProfile = profile;
    _hasSelectedProfile = true;
    notifyListeners();
  }

  void addProfile(Profile profile) {
    _profiles.add(profile);
    notifyListeners();
  }

  void removeProfile(String id) {
    _profiles.removeWhere((p) => p.id == id);
    if (_currentProfile?.id == id) {
      _currentProfile = null;
      _hasSelectedProfile = false;
    }
    notifyListeners();
  }
}

class NotificationsProvider extends ChangeNotifier {
  final List<NotificationItem> _notifications = [
    NotificationItem(
      id: '1',
      title: 'Stranger Things',
      subtitle: 'Season 5 is now streaming!',
      type: NotificationType.newRelease,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    NotificationItem(
      id: '2',
      title: 'The Witcher',
      subtitle: 'New season arriving this month',
      type: NotificationType.comingSoon,
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    NotificationItem(
      id: '3',
      title: 'Squid Game',
      subtitle: 'Added to your list - watch now!',
      type: NotificationType.recommendation,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  List<NotificationItem> get notifications => _notifications;

  void markAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index >= 0) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      notifyListeners();
    }
  }

  void clearAll() {
    _notifications.clear();
    notifyListeners();
  }
}

class NotificationItem {
  final String id;
  final String title;
  final String subtitle;
  final NotificationType type;
  final DateTime timestamp;
  final bool isRead;

  const NotificationItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.timestamp,
    this.isRead = false,
  });

  NotificationItem copyWith({bool? isRead}) {
    return NotificationItem(
      id: id,
      title: title,
      subtitle: subtitle,
      type: type,
      timestamp: timestamp,
      isRead: isRead ?? this.isRead,
    );
  }
}

enum NotificationType { newRelease, comingSoon, recommendation, update }
