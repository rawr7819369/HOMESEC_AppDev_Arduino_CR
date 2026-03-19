import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/status_badge.dart';

class NotificationDetailArgs {
  const NotificationDetailArgs({
    required this.title,
    required this.timestamp,
    required this.modeLabel,
    required this.locationLabel,
    required this.personName,
    required this.confidence,
    required this.badge,
  });

  final String title;
  final String timestamp;
  final String modeLabel;
  final String locationLabel;
  final String personName;
  final double confidence; // 0..1
  final StatusBadgeType badge;
}

class NotificationDetailScreen extends StatelessWidget {
  const NotificationDetailScreen({
    super.key,
    required this.args,
  });

  final NotificationDetailArgs args;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kBackground,
        foregroundColor: kTextPrimary,
        title: const Text('Notification'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          children: [
            _HeroImage(badge: args.badge),
            const SizedBox(height: 14),
            Text(
              args.title,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _InfoPill(
                  icon: Icons.access_time_rounded,
                  text: args.timestamp,
                ),
                _InfoPill(
                  icon: Icons.shield_rounded,
                  text: args.modeLabel,
                ),
                _InfoPill(
                  icon: Icons.place_rounded,
                  text: args.locationLabel,
                ),
              ],
            ),
            const SizedBox(height: 14),
            GlassCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Face recognition result',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: kSurfaceLight.withValues(alpha: 0.70),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.10),
                          ),
                        ),
                        child: Icon(
                          Icons.person_rounded,
                          color: kPrimary.withValues(alpha: 0.95),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              args.personName,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w900),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(999),
                                    child: LinearProgressIndicator(
                                      value: args.confidence.clamp(0, 1),
                                      minHeight: 10,
                                      backgroundColor:
                                          kBorder.withValues(alpha: 0.55),
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        args.badge == StatusBadgeType.authorized
                                            ? kSuccess
                                            : (args.badge == StatusBadgeType.alert
                                                ? kDanger
                                                : kWarning),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  '${(args.confidence * 100).round()}%',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                        color: kTextPrimary,
                                        fontWeight: FontWeight.w900,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: StatusBadge(type: args.badge),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    label: 'View Snapshot',
                    icon: Icons.photo_rounded,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Snapshot view is on Screen 7 (mock).'),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DangerButton(
                    label: 'Trigger Alarm',
                    icon: Icons.warning_amber_rounded,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Alarm triggered (mock).')),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'Dismiss',
              icon: Icons.check_rounded,
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Dismissed (mock).')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroImage extends StatelessWidget {
  const _HeroImage({required this.badge});

  final StatusBadgeType badge;

  @override
  Widget build(BuildContext context) {
    final accent = switch (badge) {
      StatusBadgeType.authorized => kSuccess,
      StatusBadgeType.alert => kDanger,
      StatusBadgeType.unknown => kWarning,
      StatusBadgeType.system => kTextSecondary,
    };

    return GlassCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(10),
      child: Stack(
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  colors: [
                    accent.withValues(alpha: 0.22),
                    kSurfaceLight.withValues(alpha: 0.70),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              ),
              child: Center(
                child: Icon(
                  Icons.image_rounded,
                  size: 72,
                  color: Colors.white.withValues(alpha: 0.14),
                ),
              ),
            ),
          ),
          Positioned(
            left: 12,
            top: 12,
            child: StatusBadge(type: badge),
          ),
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: kSurfaceLight.withValues(alpha: 0.62),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: kBorder.withValues(alpha: 0.75)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: kTextSecondary),
          const SizedBox(width: 8),
          Text(
            text,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: kTextPrimary,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}

