import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/status_badge.dart';
import 'widgets/quick_status_row.dart';
import 'widgets/recent_activity_feed.dart';
import 'widgets/security_mode_toggle.dart';
import 'widgets/smart_light_control.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  SecurityMode _mode = SecurityMode.visitor;

  bool _cameraLive = true;
  bool _alarmArmed = true;
  bool _lightsOn = true;
  bool _sensorActive = true;

  double _brightness = 72;
  final _zones = const ['Entrance', 'Living Room', 'Garage'];
  String _selectedZone = 'Entrance';

  bool _activityLoading = true;
  List<ActivityItem> _activity = const [];
  Timer? _activityTimer;

  @override
  void initState() {
    super.initState();
    _activityTimer = Timer(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        _activityLoading = false;
        _activity = const [
          ActivityItem(
            name: 'John Doe',
            timestampLabel: 'Just now • Front Door',
            badgeType: StatusBadgeType.authorized,
          ),
          ActivityItem(
            name: 'Unknown Person',
            timestampLabel: '2m ago • Garage',
            badgeType: StatusBadgeType.alert,
          ),
          ActivityItem(
            name: 'Maria Santos',
            timestampLabel: '12m ago • Entrance',
            badgeType: StatusBadgeType.authorized,
          ),
          ActivityItem(
            name: 'System',
            timestampLabel: '28m ago • Device sync complete',
            badgeType: StatusBadgeType.system,
          ),
          ActivityItem(
            name: 'Unknown Person',
            timestampLabel: '1h ago • Backyard',
            badgeType: StatusBadgeType.unknown,
          ),
        ];
      });
    });
  }

  @override
  void dispose() {
    _activityTimer?.cancel();
    super.dispose();
  }

  void _showChipToast(String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label tapped (mock).')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final badgeCount = 3;

    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TopBar(badgeCount: badgeCount),
              const SizedBox(height: 16),
              SecurityModeToggleCard(
                mode: _mode,
                onChanged: (m) {
                  setState(() => _mode = m);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        m == SecurityMode.visitor
                            ? 'Visitor Mode enabled (mock).'
                            : 'Secure Mode enabled (mock).',
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 14),
              QuickStatusRow(
                items: [
                  DeviceChipStatus(
                    label: 'Camera',
                    icon: Icons.videocam_rounded,
                    isOnline: _cameraLive,
                    onText: 'Live',
                    offText: 'Offline',
                    onTap: () => _showChipToast('Camera'),
                  ),
                  DeviceChipStatus(
                    label: 'Alarm',
                    icon: Icons.sensors_rounded,
                    isOnline: _alarmArmed,
                    onText: 'Armed',
                    offText: 'Off',
                    onTap: () => _showChipToast('Alarm'),
                  ),
                  DeviceChipStatus(
                    label: 'Lights',
                    icon: Icons.lightbulb_rounded,
                    isOnline: _lightsOn,
                    onText: 'On',
                    offText: 'Off',
                    onTap: () => _showChipToast('Lights'),
                  ),
                  DeviceChipStatus(
                    label: 'Sensor',
                    icon: Icons.motion_photos_on_rounded,
                    isOnline: _sensorActive,
                    onText: 'Active',
                    offText: 'Offline',
                    onTap: () => _showChipToast('Sensor'),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SmartLightControlCard(
                isOn: _lightsOn,
                brightness: _brightness,
                zones: _zones,
                selectedZone: _selectedZone,
                onToggle: (v) => setState(() => _lightsOn = v),
                onBrightnessChanged: (v) => setState(() => _brightness = v),
                onZoneSelected: (z) => setState(() => _selectedZone = z),
              ),
              const SizedBox(height: 14),
              RecentActivityFeed(
                isLoading: _activityLoading,
                items: _activity,
                onViewAll: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('View All (mock).')),
                  );
                },
              ),
              const SizedBox(height: 14),
              GlassCard(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(Icons.info_outline_rounded, color: kTextSecondary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'All data is currently mock/hardcoded for Phase 1 UI.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: kTextSecondary,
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

class _TopBar extends StatelessWidget {
  const _TopBar({required this.badgeCount});

  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: kSurfaceLight.withValues(alpha: 0.85),
            border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
          ),
          child: Icon(Icons.shield_moon_rounded, color: kPrimary),
        ),
        const SizedBox(width: 10),
        Text(
          'HomeSec',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
              ),
        ),
        const Spacer(),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Notifications (mock).')),
                );
              },
              icon: Icon(Icons.notifications_none_rounded, color: kTextPrimary),
            ),
            if (badgeCount > 0)
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: kDanger,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Text(
                    '$badgeCount',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: kTextPrimary,
                          fontWeight: FontWeight.w900,
                          fontSize: 11,
                        ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 6),
        InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Profile (mock).')),
            );
          },
          borderRadius: BorderRadius.circular(999),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kPrimary.withValues(alpha: 0.14),
              border: Border.all(color: kPrimary.withValues(alpha: 0.35)),
            ),
            child: Center(
              child: Text(
                'IV',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: kTextPrimary,
                    ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

