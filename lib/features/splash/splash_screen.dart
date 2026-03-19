import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.onFinished,
  });

  final VoidCallback? onFinished;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  late final AnimationController _pulseController;
  late final Animation<double> _pulseScale;
  late final Animation<double> _pulseOpacity;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
    final curved = CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeOutCubic,
    );
    _pulseScale = Tween<double>(begin: 0.85, end: 1.08).animate(curved);
    _pulseOpacity = Tween<double>(begin: 0.55, end: 0.0).animate(curved);

    _timer = Timer(const Duration(milliseconds: 2500), () {
      if (!mounted) return;
      widget.onFinished?.call();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logoCore = Container(
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            kPrimary.withValues(alpha: 0.22),
            kSecondary.withValues(alpha: 0.12),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: kPrimary.withValues(alpha: 0.22),
            blurRadius: 40,
            spreadRadius: 4,
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.shield_moon_rounded,
          size: 54,
          color: kPrimary.withValues(alpha: 0.95),
        ),
      ),
    );

    final pulseRing = AnimatedBuilder(
      animation: _pulseController,
      builder: (context, _) {
        return Opacity(
          opacity: _pulseOpacity.value,
          child: Transform.scale(
            scale: _pulseScale.value,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: kPrimary.withValues(alpha: 0.50),
                  width: 2,
                ),
              ),
            ),
          ),
        );
      },
    );

    return Scaffold(
      backgroundColor: kBackground,
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              kPrimary.withValues(alpha: 0.18),
              kBackground,
            ],
            radius: 0.95,
            center: const Alignment(0, -0.25),
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      pulseRing,
                      logoCore
                          .animate()
                          .fadeIn(duration: 450.ms, curve: Curves.easeOut)
                          .scale(
                            begin: const Offset(0.98, 0.98),
                            end: const Offset(1, 1),
                            duration: 450.ms,
                            curve: Curves.easeOut,
                          ),
                    ],
                  ),
                  const SizedBox(height: 26),
                  Text(
                    'HomeSec',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.2,
                          color: kTextPrimary,
                        ),
                  )
                      .animate()
                      .fadeIn(delay: 150.ms, duration: 450.ms)
                      .slideY(begin: 0.20, end: 0, curve: Curves.easeOut),
                  const SizedBox(height: 8),
                  Text(
                    'Smart Security. Always Watching.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: kTextSecondary,
                        ),
                  )
                      .animate()
                      .fadeIn(delay: 250.ms, duration: 450.ms)
                      .slideY(begin: 0.18, end: 0, curve: Curves.easeOut),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

