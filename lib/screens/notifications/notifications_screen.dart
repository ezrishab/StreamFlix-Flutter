import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../constants/app_colors.dart';
import '../../providers/profile_provider.dart';

final _notificationsProvider = ChangeNotifierProvider<NotificationsProvider>((ref) => NotificationsProvider());

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(_notificationsProvider);

    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Notifications',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F1)),
                  ),
                  const Spacer(),
                  if (provider.notifications.isNotEmpty)
                    GestureDetector(
                      onTap: () => provider.clearAll(),
                      child: const Text(
                        'Clear All',
                        style: TextStyle(fontSize: 13, color: Color(0xFFE50914)),
                      ),
                    ),
                ],
              ),
            ),
            if (provider.notifications.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.notifications_off_outlined, size: 64, color: Color(0xFF808080)),
                      const SizedBox(height: 16),
                      const Text(
                        'No notifications',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F1)),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'We\'ll let you know when there\'s\nsomething new to watch.',
                        style: TextStyle(fontSize: 13, color: Color(0xFF999999)),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: provider.notifications.length,
                  separatorBuilder: (_, _) => const Divider(color: Color(0xFF2F2F2F), height: 1),
                  itemBuilder: (context, index) {
                    final notif = provider.notifications[index];
                    return _buildNotificationItem(context, provider, notif);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationItem(BuildContext context, NotificationsProvider provider, NotificationItem notif) {
    final icon = _getIconForType(notif.type);
    final color = _getColorForType(notif.type);

    return GestureDetector(
      onTap: () => provider.markAsRead(notif.id),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notif.title,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: notif.isRead ? FontWeight.w500 : FontWeight.w700,
                            color: const Color(0xFFF5F5F1),
                          ),
                        ),
                      ),
                      if (!notif.isRead)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFFE50914),
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notif.subtitle,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF999999)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatTimestamp(notif.timestamp),
                    style: const TextStyle(fontSize: 10, color: Color(0xFF666666)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForType(NotificationType type) {
    switch (type) {
      case NotificationType.newRelease:
        return Icons.new_releases;
      case NotificationType.comingSoon:
        return Icons.upcoming;
      case NotificationType.recommendation:
        return Icons.recommend;
      case NotificationType.update:
        return Icons.system_update;
    }
  }

  Color _getColorForType(NotificationType type) {
    switch (type) {
      case NotificationType.newRelease:
        return const Color(0xFFE50914);
      case NotificationType.comingSoon:
        return const Color(0xFF3B82F6);
      case NotificationType.recommendation:
        return const Color(0xFF46D361);
      case NotificationType.update:
        return const Color(0xFFF59E0B);
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${timestamp.month}/${timestamp.day}/${timestamp.year}';
  }
}
