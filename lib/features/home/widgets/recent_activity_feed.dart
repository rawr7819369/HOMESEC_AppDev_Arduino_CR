import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/status_badge.dart';

class ActivityItem {
  const ActivityItem({
    required this.name,
    required this.timestampLabel,
    required this.badgeType,
  });

  final String name;
  final String timestampLabel;
  final StatusBadgeType badgeType;
}

class RecentActivityFeed extends StatelessWidget {
  const RecentActivityFeed({
    super.key,
    required this.isLoading,
    required this.items,
    required this.onViewAll,
  });

  final bool isLoading;
  final List<ActivityItem> items;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Recent Activity',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
              TextButton(
                onPressed: onViewAll,
                child: Text(
                  'View All',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: kPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (isLoading) _ShimmerList(),
          if (!isLoading && items.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: Text(
                'No activity yet.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: kTextSecondary,
                    ),
              ),
            ),
          if (!isLoading && items.isNotEmpty)
            ...items.take(5).map((e) => _ActivityRow(item: e)),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.item});

  final ActivityItem item;

  @override
  Widget build(BuildContext context) {
    final isUnknown = item.badgeType == StatusBadgeType.alert ||
        item.badgeType == StatusBadgeType.unknown;
    final avatarColor = isUnknown ? kDanger : kSuccess;
    final initials = item.name.trim().isEmpty
        ? '?'
        : item.name.trim().split(' ').take(2).map((e) => e[0]).join();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: avatarColor.withValues(alpha: 0.14),
              border: Border.all(color: avatarColor.withValues(alpha: 0.35)),
            ),
            child: Center(
              child: Text(
                initials.toUpperCase(),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: kTextPrimary,
                      fontWeight: FontWeight.w900,
                    ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.timestampLabel,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: kTextSecondary,
                      ),
                ),
              ],
            ),
          ),
          StatusBadge(type: item.badgeType, compact: true),
        ],
      ),
    );
  }
}

class _ShimmerList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final base = kSurfaceLight.withValues(alpha: 0.60);
    final highlight = Colors.white.withValues(alpha: 0.10);

    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      child: Column(
        children: List.generate(5, (i) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 12, width: double.infinity, color: Colors.white),
                      const SizedBox(height: 8),
                      Container(height: 10, width: 140, color: Colors.white),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(height: 22, width: 88, color: Colors.white),
              ],
            ),
          );
        }),
      ),
    );
  }
}

