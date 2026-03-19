import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

enum StatusBadgeType { authorized, unknown, alert, system }

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.type,
    this.compact = false,
  });

  final StatusBadgeType type;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final (label, color, icon) = switch (type) {
      StatusBadgeType.authorized => ('AUTHORIZED', kSuccess, Icons.verified_rounded),
      StatusBadgeType.unknown => ('UNKNOWN', kWarning, Icons.help_rounded),
      StatusBadgeType.alert => ('ALERT', kDanger, Icons.warning_amber_rounded),
      StatusBadgeType.system => ('SYSTEM', kTextSecondary, Icons.settings_rounded),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.40)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: compact ? 14 : 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.25,
                  fontSize: compact ? 11 : null,
                ),
          ),
        ],
      ),
    );
  }
}

