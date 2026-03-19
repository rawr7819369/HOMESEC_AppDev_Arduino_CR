import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/glass_card.dart';
import 'admin_guard.dart';
import 'face_registration_screen.dart';
import 'registered_faces_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminGuard(
      child: Scaffold(
        backgroundColor: kBackground,
        appBar: AppBar(
          backgroundColor: kBackground,
          foregroundColor: kTextPrimary,
          title: const Text('Admin Panel'),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Admin Panel',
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
                      'ADMIN',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: kTextPrimary,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.25,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _StatsRow(
                items: const [
                  _Stat(label: 'Registered Faces', value: '7'),
                  _Stat(label: 'Alerts Today', value: '3'),
                  _Stat(label: 'Unknown Detections', value: '12'),
                  _Stat(label: 'Active Devices', value: '1'),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                'Quick actions',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
              ),
              const SizedBox(height: 10),
              _ActionsGrid(
                onRegisterFace: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const FaceRegistrationScreen(),
                    ),
                  );
                },
                onViewFaces: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const RegisteredFacesScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 14),
              Text(
                'Recent registrations',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
              ),
              const SizedBox(height: 10),
              GlassCard(
                borderRadius: 18,
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: const [
                    _MiniFaceRow(name: 'John Doe', role: 'Family'),
                    _MiniFaceRow(name: 'Maria Santos', role: 'Staff'),
                    _MiniFaceRow(name: 'Alex Cruz', role: 'Visitor'),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Recent alerts',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
              ),
              const SizedBox(height: 10),
              GlassCard(
                borderRadius: 18,
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: const [
                    _MiniAlertRow(title: 'Unknown detected', subtitle: '2m ago • Garage'),
                    _MiniAlertRow(title: 'Unknown detected', subtitle: '1h ago • Backyard'),
                    _MiniAlertRow(title: 'Alarm triggered', subtitle: 'Yesterday • 11:52 PM'),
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

class _Stat {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.items});

  final List<_Stat> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: items.map((e) => _StatCard(item: e)).toList(),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.item});

  final _Stat item;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width - 16 * 2 - 12) / 2,
      child: GlassCard(
        borderRadius: 18,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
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

class _ActionsGrid extends StatelessWidget {
  const _ActionsGrid({
    required this.onRegisterFace,
    required this.onViewFaces,
  });

  final VoidCallback onRegisterFace;
  final VoidCallback onViewFaces;

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.1,
      ),
      children: [
        _ActionCard(
          icon: Icons.photo_camera_front_rounded,
          title: 'Register New Face',
          onTap: onRegisterFace,
          accent: kPrimary,
        ),
        _ActionCard(
          icon: Icons.groups_rounded,
          title: 'View Registered Faces',
          onTap: onViewFaces,
          accent: kSuccess,
        ),
        _ActionCard(
          icon: Icons.insights_rounded,
          title: 'View Analytics',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Analytics (mock).')),
            );
          },
          accent: kSecondary,
        ),
        _ActionCard(
          icon: Icons.settings_input_component_rounded,
          title: 'Device Management',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Device management (mock).')),
            );
          },
          accent: kWarning,
        ),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.title,
    required this.onTap,
    required this.accent,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: GlassCard(
        borderRadius: 18,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent.withValues(alpha: 0.16),
                border: Border.all(color: accent.withValues(alpha: 0.40)),
              ),
              child: Icon(icon, color: accent),
            ),
            const Spacer(),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              'Open',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: kTextSecondary,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniFaceRow extends StatelessWidget {
  const _MiniFaceRow({required this.name, required this.role});

  final String name;
  final String role;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kPrimary.withValues(alpha: 0.14),
              border: Border.all(color: kPrimary.withValues(alpha: 0.35)),
            ),
            child: const Icon(Icons.person_rounded, color: kTextPrimary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  role,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: kTextSecondary,
                      ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: kTextSecondary),
        ],
      ),
    );
  }
}

class _MiniAlertRow extends StatelessWidget {
  const _MiniAlertRow({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kDanger.withValues(alpha: 0.14),
              border: Border.all(color: kDanger.withValues(alpha: 0.35)),
            ),
            child: Icon(Icons.warning_amber_rounded, color: kDanger),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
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
          Icon(Icons.chevron_right_rounded, color: kTextSecondary),
        ],
      ),
    );
  }
}

