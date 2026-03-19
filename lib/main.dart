import 'package:flutter/material.dart';

import 'core/constants/app_colors.dart';
import 'core/constants/app_text_styles.dart';
import 'features/splash/splash_screen.dart';
import 'features/auth/login/login_screen.dart';
import 'features/auth/signup/signup_screen.dart';
import 'features/camera/camera_view_screen.dart';
import 'features/camera/snapshot_screen.dart';
import 'features/home/home_screen.dart';
import 'features/notifications/notifications_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/recordings/recording_player_screen.dart';
import 'features/recordings/recordings_screen.dart';
import 'features/welcome/welcome_screen.dart';

void main() {
  runApp(const HomeSecApp());
}

final GlobalKey<NavigatorState> _navKey = GlobalKey<NavigatorState>();
final GlobalKey<ScaffoldMessengerState> _messengerKey =
    GlobalKey<ScaffoldMessengerState>();

class HomeSecApp extends StatelessWidget {
  const HomeSecApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HomeSec',
      navigatorKey: _navKey,
      scaffoldMessengerKey: _messengerKey,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBackground,
        colorScheme: const ColorScheme.dark(
          primary: kPrimary,
          secondary: kSecondary,
          surface: kSurface,
        ),
        textTheme: buildHomeSecTextTheme(),
        useMaterial3: true,
      ),
      home: SplashScreen(
        onFinished: () {
          _navKey.currentState?.pushReplacement(
            MaterialPageRoute<void>(
              builder: (_) => WelcomeScreen(
                onGetStarted: () {
                  _navKey.currentState?.push(
                    MaterialPageRoute<void>(
                      builder: (_) => SignUpScreen(
                        onCreatedAccount: () {
                          _navKey.currentState?.pushAndRemoveUntil(
                            MaterialPageRoute<void>(
                              builder: (_) => const MainShell(),
                            ),
                            (route) => false,
                          );
                        },
                        onGoToSignIn: () {
                          _navKey.currentState?.push(
                            MaterialPageRoute<void>(
                              builder: (_) => LoginScreen(
                                onSignedIn: () {
                                  _navKey.currentState?.pushAndRemoveUntil(
                                    MaterialPageRoute<void>(
                                      builder: (_) => const MainShell(),
                                    ),
                                    (route) => false,
                                  );
                                },
                                onGoToSignUp: () {
                                  _messengerKey.currentState?.showSnackBar(
                                    const SnackBar(
                                      content: Text('You are already signing up.'),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
                onSignIn: () {
                  _navKey.currentState?.push(
                    MaterialPageRoute<void>(
                      builder: (_) => LoginScreen(
                        onSignedIn: () {
                          _navKey.currentState?.pushAndRemoveUntil(
                            MaterialPageRoute<void>(
                              builder: (_) => const MainShell(),
                            ),
                            (route) => false,
                          );
                        },
                        onGoToSignUp: () {
                          _navKey.currentState?.push(
                            MaterialPageRoute<void>(
                              builder: (_) => SignUpScreen(
                                onCreatedAccount: () {
                                  _navKey.currentState?.pushAndRemoveUntil(
                                    MaterialPageRoute<void>(
                                      builder: (_) => const MainShell(),
                                    ),
                                    (route) => false,
                                  );
                                },
                                onGoToSignIn: () {
                                  _navKey.currentState?.pop();
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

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