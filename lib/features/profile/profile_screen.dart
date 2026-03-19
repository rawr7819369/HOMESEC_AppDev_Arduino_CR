import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/glass_card.dart';
import '../../services/mock_session.dart';
import '../../app/main_shell.dart';
import '../admin/admin_dashboard_screen.dart';
import '../settings/settings_screen.dart';
import '../welcome/welcome_flow_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kBackground,
        foregroundColor: kTextPrimary,
        title: const Text('Profile'),
        actions: [
          ValueListenableBuilder<MockUser?>(
            valueListenable: MockSession.currentUser,
            builder: (context, user, _) {
              final isAdmin = user?.isAdmin == true;
              return IconButton(
                tooltip: isAdmin ? 'Admin Panel' : 'Admin Panel (locked)',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AdminDashboardScreen(),
                    ),
                  );
                },
                icon: Icon(
                  Icons.admin_panel_settings_rounded,
                  color: isAdmin ? kPrimary : kTextSecondary,
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SettingsScreen(),
                ),
              );
            },
            icon: const Icon(Icons.settings_rounded),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          children: [
            GlassCard(
              borderRadius: 18,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: kPrimary.withValues(alpha: 0.14),
                          border: Border.all(
                            color: kPrimary.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'IV',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w900,
                                ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: -2,
                        bottom: -2,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: kSurfaceLight.withValues(alpha: 0.85),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.10),
                            ),
                          ),
                          child: Icon(
                            Icons.edit_rounded,
                            size: 16,
                            color: kPrimary.withValues(alpha: 0.95),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ValueListenableBuilder<MockUser?>(
                          valueListenable: MockSession.currentUser,
                          builder: (context, user, _) {
                            return Text(
                              user?.name ?? 'Guest',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w900,
                                  ),
                            );
                          },
                        ),
                        const SizedBox(height: 4),
                        ValueListenableBuilder<MockUser?>(
                          valueListenable: MockSession.currentUser,
                          builder: (context, user, _) {
                            return Text(
                              user?.email ?? 'Not signed in',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: kTextSecondary,
                                  ),
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        ValueListenableBuilder<MockUser?>(
                          valueListenable: MockSession.currentUser,
                          builder: (context, user, _) {
                            return _RoleChip(
                              label: (user?.isAdmin ?? false) ? 'Admin' : 'User',
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit profile',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Edit profile (mock).')),
                      );
                    },
                    icon: Icon(Icons.edit_outlined, color: kTextSecondary),
                  ),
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
                    'Account Info',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 12),
                  _InfoRow(label: 'Name', value: 'Ivan Bautista'),
                  _InfoRow(label: 'Email', value: 'ivan@example.com'),
                  _InfoRow(label: 'Phone', value: '+63 9xx xxx xxxx'),
                  _InfoRow(label: 'Role', value: 'Admin'),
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
                    'Security',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 10),
                  _ToggleRow(
                    title: 'Two-Factor Auth',
                    subtitle: 'Extra protection for your account',
                    initialValue: false,
                  ),
                  const SizedBox(height: 8),
                  _ToggleRow(
                    title: 'Biometric login',
                    subtitle: 'Use fingerprint/face unlock',
                    initialValue: true,
                  ),
                  const SizedBox(height: 10),
                  SecondaryButton(
                    label: 'Change Password',
                    icon: Icons.lock_reset_rounded,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Change password (Phase 2 Firebase).'),
                        ),
                      );
                    },
                  ),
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
                    'Activity',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 12),
                  _InfoRow(label: 'Total alerts received', value: '14'),
                  _InfoRow(label: 'Faces registered', value: '7'),
                  _InfoRow(label: 'Last login', value: 'Today • 10:41 PM'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            DangerButton(
              label: 'Sign Out',
              icon: Icons.logout_rounded,
              onPressed: () {
                MockSession.signOut();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute<void>(
                    builder: (_) => WelcomeFlowScreen(
                      onAuthed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute<void>(
                            builder: (_) => const MainShell(),
                          ),
                          (route) => false,
                        );
                      },
                    ),
                  ),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleChip extends StatelessWidget {
  const _RoleChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: kPrimary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: kPrimary.withValues(alpha: 0.40)),
      ),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: kTextPrimary,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.25,
            ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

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

class _ToggleRow extends StatefulWidget {
  const _ToggleRow({
    required this.title,
    required this.subtitle,
    required this.initialValue,
  });

  final String title;
  final String subtitle;
  final bool initialValue;

  @override
  State<_ToggleRow> createState() => _ToggleRowState();
}

class _ToggleRowState extends State<_ToggleRow> {
  late bool _value = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      borderRadius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      backgroundColor: kSurfaceLight.withValues(alpha: 0.55),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  widget.subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: kTextSecondary,
                      ),
                ),
              ],
            ),
          ),
          Switch(
            value: _value,
            onChanged: (v) {
              setState(() => _value = v);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${widget.title}: ${v ? 'ON' : 'OFF'} (mock).')),
              );
            },
            activeThumbColor: kPrimary,
            activeTrackColor: kPrimary.withValues(alpha: 0.28),
            inactiveThumbColor: kTextSecondary,
            inactiveTrackColor: kBorder.withValues(alpha: 0.55),
          ),
        ],
      ),
    );
  }
}

