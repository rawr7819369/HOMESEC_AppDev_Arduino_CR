import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/glass_card.dart';

class DeviceChipStatus {
  const DeviceChipStatus({
    required this.label,
    required this.icon,
    required this.isOnline,
    required this.onText,
    required this.offText,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isOnline;
  final String onText;
  final String offText;
  final VoidCallback onTap;
}

class QuickStatusRow extends StatelessWidget {
  const QuickStatusRow({super.key, required this.items});

  final List<DeviceChipStatus> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: items.map((e) => _StatusChip(item: e)).toList(),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.item});

  final DeviceChipStatus item;

  @override
  Widget build(BuildContext context) {
    final dotColor = item.isOnline ? kSuccess : kTextSecondary;

    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(999),
      child: GlassCard(
        borderRadius: 999,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(item.icon, size: 18, color: kTextSecondary),
            const SizedBox(width: 8),
            Text(
              item.label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: kTextPrimary,
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: dotColor,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              item.isOnline ? item.onText : item.offText,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: kTextSecondary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

