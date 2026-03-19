import 'package:flutter/material.dart';

import '../auth/login/login_screen.dart';
import '../auth/signup/signup_screen.dart';
import '../welcome/welcome_screen.dart';

/// Simple Phase 1 navigation wrapper around `WelcomeScreen`.
/// This keeps sign-out / auth flows consistent.
class WelcomeFlowScreen extends StatelessWidget {
  const WelcomeFlowScreen({
    super.key,
    required this.onAuthed,
  });

  final VoidCallback onAuthed;

  @override
  Widget build(BuildContext context) {
    return WelcomeScreen(
      onGetStarted: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => SignUpScreen(
              onCreatedAccount: onAuthed,
              onGoToSignIn: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => LoginScreen(
                    onSignedIn: onAuthed,
                    onGoToSignUp: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('You are already signing up.')),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        );
      },
      onSignIn: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => LoginScreen(
              onSignedIn: onAuthed,
              onGoToSignUp: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SignUpScreen(
                      onCreatedAccount: onAuthed,
                      onGoToSignIn: () => Navigator.of(context).pop(),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

