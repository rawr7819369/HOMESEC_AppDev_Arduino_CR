import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/glass_card.dart';
import 'admin_guard.dart';
import 'registered_faces_screen.dart';

class FaceDetailScreen extends StatelessWidget {
  const FaceDetailScreen({
    super.key,
    required this.face,
  });

  final FaceItem face;

  @override
  Widget build(BuildContext context) {
    final statusColor = face.isActive ? kSuccess : kTextSecondary;

    return AdminGuard(
      child: Scaffold(
        backgroundColor: kBackground,
        appBar: AppBar(
          backgroundColor: kBackground,
          foregroundColor: kTextPrimary,
          title: const Text('Face Detail'),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            children: [
              GlassCard(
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
                              kPrimary.withValues(alpha: 0.14),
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
                            Icons.person_rounded,
                            size: 72,
                            color: Colors.white.withValues(alpha: 0.14),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      top: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                          border:
                              Border.all(color: statusColor.withValues(alpha: 0.35)),
                        ),
                        child: Text(
                          face.isActive ? 'ACTIVE' : 'DISABLED',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: statusColor,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.25,
                              ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      face.name,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: kPrimary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: kPrimary.withValues(alpha: 0.40)),
                    ),
                    child: Text(
                      face.relation.toUpperCase(),
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: kTextPrimary,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.25,
                            fontSize: 11,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              GlassCard(
                borderRadius: 18,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Info',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    const SizedBox(height: 10),
                    const _InfoLine(label: 'Registered date', value: 'Mar 10, 2026'),
                    const _InfoLine(label: 'Access level', value: 'Full Access'),
                    const _InfoLine(label: 'Last recognized', value: 'Today • 10:42 PM'),
                    const _InfoLine(label: 'Total recognitions', value: '42'),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              GlassCard(
                borderRadius: 18,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recognition history',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    const SizedBox(height: 10),
                    const _HistoryRow(
                      time: 'Today • 10:42 PM',
                      subtitle: 'Entrance camera',
                    ),
                    const _HistoryRow(
                      time: 'Yesterday • 08:10 PM',
                      subtitle: 'Garage camera',
                    ),
                    const _HistoryRow(
                      time: 'Mar 12 • 07:05 PM',
                      subtitle: 'Backyard camera',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      label: 'Edit Details',
                      icon: Icons.edit_rounded,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Edit details (mock).')),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: PrimaryButton(
                      label: face.isActive ? 'Disable Access' : 'Enable Access',
                      icon: face.isActive
                          ? Icons.lock_rounded
                          : Icons.lock_open_rounded,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Toggle access (mock).')),
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              GlassCard(
                borderRadius: 18,
                padding: const EdgeInsets.all(16),
                borderColor: kDanger.withValues(alpha: 0.35),
                backgroundColor: kDanger.withValues(alpha: 0.06),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Danger zone',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: kDanger,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Permanently remove face data with confirmation.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: kTextSecondary,
                          ),
                    ),
                    const SizedBox(height: 12),
                    DangerButton(
                      label: 'Delete Face',
                      icon: Icons.delete_outline_rounded,
                      onPressed: () async {
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: kSurface,
                            title: const Text('Delete this face?'),
                            content: Text(
                              'This is a mock UI action in Phase 1.',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: kTextSecondary,
                                  ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(ctx).pop(false),
                                child: Text(
                                  'Cancel',
                                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                        color: kPrimary,
                                        fontWeight: FontWeight.w800,
                                      ),
                                ),
                              ),
                              TextButton(
                                onPressed: () => Navigator.of(ctx).pop(true),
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
                        if (ok != true || !context.mounted) return;
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Deleted (mock).')),
                        );
                      },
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

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: kTextSecondary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: kTextPrimary,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.time, required this.subtitle});

  final String time;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kPrimary.withValues(alpha: 0.12),
              border: Border.all(color: kPrimary.withValues(alpha: 0.35)),
            ),
            child: Icon(Icons.history_rounded, color: kPrimary, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  time,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: kTextSecondary,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

