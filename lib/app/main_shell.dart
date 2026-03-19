import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../features/camera/camera_view_screen.dart';
import '../features/camera/snapshot_screen.dart';
import '../features/home/home_screen.dart';
import '../features/notifications/notifications_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/recordings/recording_player_screen.dart';
import '../features/recordings/recordings_screen.dart';

/// Root layout with bottom navigation (Phase 1 UI).
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const HomeScreen(),
      CameraViewScreen(
        onOpenSnapshots: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const SnapshotScreen(),
            ),
          );
        },
      ),
      const NotificationsScreen(),
      RecordingsScreen(
        onOpenRecording: (item) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => RecordingPlayerScreen(item: item),
            ),
          );
        },
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: kSurface.withValues(alpha: 0.92),
        indicatorColor: kPrimary.withValues(alpha: 0.14),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.videocam_outlined),
            selectedIcon: Icon(Icons.videocam_rounded),
            label: 'Camera',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_outlined),
            selectedIcon: Icon(Icons.notifications_rounded),
            label: 'Alerts',
          ),
          NavigationDestination(
            icon: Icon(Icons.video_library_outlined),
            selectedIcon: Icon(Icons.video_library_rounded),
            label: 'Records',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

