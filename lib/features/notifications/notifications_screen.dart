import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/status_badge.dart';
import 'notification_detail_screen.dart';

enum NotificationFilter { all, alerts, access, system }

enum NotificationType { alert, access, system }

class AppNotificationItem {
  const AppNotificationItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.isRead,
  });

  final String id;
  final String title;
  final String subtitle;
  final NotificationType type;
  final bool isRead;
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  NotificationFilter _filter = NotificationFilter.all;

  final List<AppNotificationItem> _all = [
    const AppNotificationItem(
      id: 'n1',
      title: 'Unknown Person Detected',
      subtitle: '2m ago • Garage • Secure Mode',
      type: NotificationType.alert,
      isRead: false,
    ),
    const AppNotificationItem(
      id: 'n2',
      title: 'Authorized Access',
      subtitle: '12m ago • Entrance • John Doe ✓',
      type: NotificationType.access,
      isRead: true,
    ),
    const AppNotificationItem(
      id: 'n3',
      title: 'System Sync Complete',
      subtitle: '28m ago • Device heartbeat received',
      type: NotificationType.system,
      isRead: false,
    ),
    const AppNotificationItem(
      id: 'n4',
      title: 'Unknown Person Detected',
      subtitle: '1h ago • Backyard • Visitor Mode',
      type: NotificationType.alert,
      isRead: true,
    ),
  ];

  List<AppNotificationItem> get _items {
    final list = List<AppNotificationItem>.from(_all);
    return switch (_filter) {
      NotificationFilter.all => list,
      NotificationFilter.alerts =>
        list.where((e) => e.type == NotificationType.alert).toList(),
      NotificationFilter.access =>
        list.where((e) => e.type == NotificationType.access).toList(),
      NotificationFilter.system =>
        list.where((e) => e.type == NotificationType.system).toList(),
    };
  }

  void _markAllRead() {
    setState(() {
      for (var i = 0; i < _all.length; i++) {
        _all[i] = AppNotificationItem(
          id: _all[i].id,
          title: _all[i].title,
          subtitle: _all[i].subtitle,
          type: _all[i].type,
          isRead: true,
        );
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Marked all as read (mock).')),
    );
  }

  void _openDetail(AppNotificationItem item) {
    final badge = switch (item.type) {
      NotificationType.alert => StatusBadgeType.alert,
      NotificationType.access => StatusBadgeType.authorized,
      NotificationType.system => StatusBadgeType.system,
    };

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => NotificationDetailScreen(
          args: NotificationDetailArgs(
            title: item.title,
            timestamp: item.subtitle.split('•').first.trim(),
            modeLabel: item.subtitle.contains('Secure') ? 'Secure Mode' : 'Visitor Mode',
            locationLabel: item.subtitle.contains('Garage')
                ? 'Garage'
                : (item.subtitle.contains('Entrance')
                    ? 'Entrance'
                    : (item.subtitle.contains('Backyard') ? 'Backyard' : 'Home')),
            personName: item.title.contains('Unknown') ? 'Unknown' : 'Registered user',
            confidence: item.type == NotificationType.system ? 1 : (item.type == NotificationType.access ? 0.94 : 0.61),
            badge: badge,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kBackground,
        foregroundColor: kTextPrimary,
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: _all.isEmpty ? null : _markAllRead,
            child: Text(
              'Mark all read',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: kPrimary,
                    fontWeight: FontWeight.w900,
                  ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: _FilterTabs(
                value: _filter,
                onChanged: (v) => setState(() => _filter = v),
              ),
            ),
            Expanded(
              child: items.isEmpty
                  ? _EmptyState(
                      title: 'No notifications yet',
                      subtitle: 'Alerts and access events will appear here.',
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      itemCount: items.length,
                      itemBuilder: (context, i) {
                        final item = items[i];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Dismissible(
                            key: ValueKey(item.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 18),
                              decoration: BoxDecoration(
                                color: kDanger.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Icon(Icons.delete_rounded, color: kDanger),
                            ),
                            onDismissed: (_) {
                              setState(() => _all.removeWhere((e) => e.id == item.id));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Dismissed (mock).')),
                              );
                            },
                            child: _NotificationCard(
                              item: item,
                              onTap: () => _openDetail(item),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterTabs extends StatelessWidget {
  const _FilterTabs({required this.value, required this.onChanged});

  final NotificationFilter value;
  final ValueChanged<NotificationFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget tab(String label, NotificationFilter v) {
      final selected = value == v;
      return InkWell(
        onTap: () => onChanged(v),
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: selected
                ? kPrimary.withValues(alpha: 0.16)
                : kSurfaceLight.withValues(alpha: 0.55),
            border: Border.all(
              color: selected
                  ? kPrimary.withValues(alpha: 0.55)
                  : kBorder.withValues(alpha: 0.7),
            ),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: selected ? kTextPrimary : kTextSecondary,
                  fontWeight: FontWeight.w900,
                ),
          ),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          tab('All', NotificationFilter.all),
          const SizedBox(width: 10),
          tab('Alerts', NotificationFilter.alerts),
          const SizedBox(width: 10),
          tab('Access', NotificationFilter.access),
          const SizedBox(width: 10),
          tab('System', NotificationFilter.system),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
    required this.onTap,
  });

  final AppNotificationItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (icon, stripeColor) = switch (item.type) {
      NotificationType.alert => (Icons.warning_amber_rounded, kDanger),
      NotificationType.access => (Icons.verified_rounded, kSuccess),
      NotificationType.system => (Icons.settings_rounded, kTextSecondary),
    };

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: GlassCard(
        borderRadius: 18,
        padding: EdgeInsets.zero,
        child: Row(
          children: [
            Container(
              width: 5,
              height: 92,
              decoration: BoxDecoration(
                color: stripeColor.withValues(alpha: 0.85),
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(18),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: stripeColor.withValues(alpha: 0.14),
                        border: Border.all(
                          color: stripeColor.withValues(alpha: 0.30),
                        ),
                      ),
                      child: Icon(icon, color: stripeColor),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.subtitle,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: kTextSecondary,
                                ),
                          ),
                        ],
                      ),
                    ),
                    if (!item.isRead)
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: kPrimary,
                          boxShadow: [
                            BoxShadow(
                              color: kPrimary.withValues(alpha: 0.22),
                              blurRadius: 14,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: GlassCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.notifications_off_outlined,
                  size: 64,
                  color: kPrimary.withValues(alpha: 0.85),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: kTextSecondary,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

