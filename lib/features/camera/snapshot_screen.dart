import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/status_badge.dart';

enum SnapshotFilter { all, authorized, unknown, alerts }

class SnapshotItem {
  const SnapshotItem({
    required this.id,
    required this.timestamp,
    required this.badge,
  });

  final String id;
  final String timestamp;
  final StatusBadgeType badge;
}

class SnapshotScreen extends StatefulWidget {
  const SnapshotScreen({super.key});

  @override
  State<SnapshotScreen> createState() => _SnapshotScreenState();
}

class _SnapshotScreenState extends State<SnapshotScreen> {
  SnapshotFilter _filter = SnapshotFilter.all;

  final _all = <SnapshotItem>[
    const SnapshotItem(
      id: 's1',
      timestamp: 'Today • 10:42 PM',
      badge: StatusBadgeType.authorized,
    ),
    const SnapshotItem(
      id: 's2',
      timestamp: 'Today • 10:18 PM',
      badge: StatusBadgeType.alert,
    ),
    const SnapshotItem(
      id: 's3',
      timestamp: 'Yesterday • 11:55 PM',
      badge: StatusBadgeType.unknown,
    ),
    const SnapshotItem(
      id: 's4',
      timestamp: 'Yesterday • 08:10 PM',
      badge: StatusBadgeType.authorized,
    ),
    const SnapshotItem(
      id: 's5',
      timestamp: '2 days ago • 06:32 PM',
      badge: StatusBadgeType.system,
    ),
    const SnapshotItem(
      id: 's6',
      timestamp: '3 days ago • 01:02 PM',
      badge: StatusBadgeType.authorized,
    ),
  ];

  List<SnapshotItem> get _filtered {
    return switch (_filter) {
      SnapshotFilter.all => _all,
      SnapshotFilter.authorized =>
        _all.where((e) => e.badge == StatusBadgeType.authorized).toList(),
      SnapshotFilter.unknown =>
        _all.where((e) => e.badge == StatusBadgeType.unknown).toList(),
      SnapshotFilter.alerts =>
        _all.where((e) => e.badge == StatusBadgeType.alert).toList(),
    };
  }

  void _openDetail(SnapshotItem item) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _SnapshotDetail(item: item),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: const Text('Snapshots'),
        backgroundColor: kBackground,
        foregroundColor: kTextPrimary,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: _FilterBar(
                value: _filter,
                onChanged: (v) => setState(() => _filter = v),
              ),
            ),
            Expanded(
              child: items.isEmpty
                  ? _EmptyState(
                      title: 'No snapshots',
                      subtitle: 'Capture a snapshot from Camera to see it here.',
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.95,
                      ),
                      itemCount: items.length,
                      itemBuilder: (context, i) {
                        final item = items[i];
                        return _SnapshotCard(
                          item: item,
                          onTap: () => _openDetail(item),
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

class _FilterBar extends StatelessWidget {
  const _FilterBar({required this.value, required this.onChanged});

  final SnapshotFilter value;
  final ValueChanged<SnapshotFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget chip(String label, SnapshotFilter v) {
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
                  fontWeight: FontWeight.w800,
                ),
          ),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          chip('All', SnapshotFilter.all),
          const SizedBox(width: 10),
          chip('Authorized', SnapshotFilter.authorized),
          const SizedBox(width: 10),
          chip('Unknown', SnapshotFilter.unknown),
          const SizedBox(width: 10),
          chip('Alerts', SnapshotFilter.alerts),
        ],
      ),
    );
  }
}

class _SnapshotCard extends StatelessWidget {
  const _SnapshotCard({required this.item, required this.onTap});

  final SnapshotItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tone = switch (item.badge) {
      StatusBadgeType.authorized => kSuccess,
      StatusBadgeType.unknown => kWarning,
      StatusBadgeType.alert => kDanger,
      StatusBadgeType.system => kTextSecondary,
    };

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: GlassCard(
        borderRadius: 18,
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: LinearGradient(
                    colors: [
                      tone.withValues(alpha: 0.22),
                      kSurfaceLight.withValues(alpha: 0.65),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.image_rounded,
                    size: 44,
                    color: Colors.white.withValues(alpha: 0.14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              item.timestamp,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: kTextSecondary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: StatusBadge(type: item.badge, compact: true),
            ),
          ],
        ),
      ),
    );
  }
}

class _SnapshotDetail extends StatelessWidget {
  const _SnapshotDetail({required this.item});

  final SnapshotItem item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: const Text('Snapshot'),
        backgroundColor: kBackground,
        foregroundColor: kTextPrimary,
        actions: [
          IconButton(
            tooltip: 'Share',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Share (mock).')),
              );
            },
            icon: const Icon(Icons.share_rounded),
          ),
          IconButton(
            tooltip: 'Delete',
            onPressed: () {
              showDialog<void>(
                context: context,
                builder: (ctx) => AlertDialog(
                  backgroundColor: kSurface,
                  title: const Text('Delete snapshot?'),
                  content: Text(
                    'This is a mock UI action in Phase 1.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: kTextSecondary,
                        ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: Text(
                        'Cancel',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: kPrimary,
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Deleted (mock).')),
                        );
                      },
                      child: Text(
                        'Delete',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: kDanger,
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.delete_outline_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: GlassCard(
                  borderRadius: 18,
                  padding: const EdgeInsets.all(10),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          gradient: LinearGradient(
                            colors: [
                              kPrimary.withValues(alpha: 0.10),
                              kSurfaceLight.withValues(alpha: 0.70),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.08),
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.image_rounded,
                            size: 72,
                            color: Colors.white.withValues(alpha: 0.14),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 12,
                        top: 12,
                        child: StatusBadge(type: item.badge),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              GlassCard(
                borderRadius: 18,
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(Icons.access_time_rounded, color: kTextSecondary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item.timestamp,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
                  Icons.photo_library_outlined,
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

