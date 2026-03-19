import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/glass_card.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({
    super.key,
    required this.onGetStarted,
    required this.onSignIn,
  });

  final VoidCallback onGetStarted;
  final VoidCallback onSignIn;

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late final AnimationController _bgController;
  late final AnimationController _introController;
  late final Animation<double> _introFade;
  late final Animation<Offset> _introSlide;

  @override
  void initState() {
    super.initState();
    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    )..forward();

    _introFade = CurvedAnimation(
      parent: _introController,
      curve: Curves.easeOutCubic,
    );
    _introSlide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _introController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _bgController.dispose();
    _introController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      body: AnimatedBuilder(
        animation: _bgController,
        builder: (context, _) {
          final t = _bgController.value * 2 * math.pi;
          return Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment(-0.8 + 0.25 * math.sin(t), -1),
                    end: Alignment(0.8, 1 - 0.25 * math.cos(t)),
                    colors: [
                      kBackground,
                      kBackground,
                      kPrimary.withValues(alpha: 0.10),
                      kSecondary.withValues(alpha: 0.08),
                      kBackground,
                    ],
                    stops: const [0, 0.35, 0.62, 0.78, 1],
                  ),
                ),
              ),
              IgnorePointer(
                child: CustomPaint(
                  painter: _DiagonalGridPainter(
                    lineColor: Colors.white.withValues(alpha: 0.05),
                    highlightColor: kPrimary.withValues(alpha: 0.06),
                    phase: _bgController.value,
                  ),
                ),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: FadeTransition(
                      opacity: _introFade,
                      child: SlideTransition(
                        position: _introSlide,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _HeroCard(phase: _bgController.value),
                            const SizedBox(height: 28),
                            Text(
                              'Secure Your Home.\nAnywhere.',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    height: 1.05,
                                  ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Real-time monitoring, smart lighting control, and instant alerts — powered by your HomeSec device.',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: kTextSecondary,
                                  ),
                            ),
                            const SizedBox(height: 26),
                            PrimaryButton(
                              label: 'Get Started',
                              icon: Icons.arrow_forward_rounded,
                              onPressed: widget.onGetStarted,
                            ),
                            const SizedBox(height: 12),
                            SecondaryButton(
                              label: 'Sign In',
                              icon: Icons.login_rounded,
                              onPressed: widget.onSignIn,
                            ),
                            const SizedBox(height: 20),
                            Center(
                              child: TextButton(
                                onPressed: widget.onSignIn,
                                child: Text(
                                  'Already have an account? Sign In',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                        color: kPrimary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.phase});

  final double phase;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ModeChip(
                  label: 'VISITOR MODE',
                  color: kSuccess,
                  icon: Icons.lock_open_rounded,
                ),
                const SizedBox(height: 10),
                _ModeChip(
                  label: 'SECURE MODE',
                  color: kDanger,
                  icon: Icons.lock_rounded,
                ),
                const SizedBox(height: 14),
                Text(
                  'Smart Security.\nAlways Watching.',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        height: 1.12,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Face recognition • Alerts • Smart lights',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: kTextSecondary,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      kPrimary.withValues(alpha: 0.26),
                      kSecondary.withValues(alpha: 0.12),
                      Colors.transparent,
                    ],
                    stops: const [0, 0.45, 1],
                  ),
                ),
              ),
              Container(
                width: 86,
                height: 86,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kSurfaceLight.withValues(alpha: 0.65),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.10),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.shield_rounded,
                  size: 44,
                  color: Color.lerp(
                    kPrimary,
                    kSecondary,
                    (math.sin(phase * 2 * math.pi) + 1) / 2,
                  )!
                      .withValues(alpha: 0.95),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({
    required this.label,
    required this.color,
    required this.icon,
  });

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.35),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
          ),
        ],
      ),
    );
  }
}

class _DiagonalGridPainter extends CustomPainter {
  _DiagonalGridPainter({
    required this.lineColor,
    required this.highlightColor,
    required this.phase,
  });

  final Color lineColor;
  final Color highlightColor;
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 28.0;
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Slight diagonal grid.
    canvas.save();
    canvas.translate(size.width * 0.12, -size.height * 0.08);
    canvas.rotate(-0.18);

    final diag = math.sqrt(size.width * size.width + size.height * size.height);
    final cols = (diag / spacing).ceil();
    final rows = (diag / spacing).ceil();

    for (var i = 0; i <= cols; i++) {
      final x = i * spacing;
      final isHighlight = ((i + (phase * 12).floor()) % 11) == 0;
      p.color = isHighlight ? highlightColor : lineColor;
      canvas.drawLine(Offset(x, 0), Offset(x, diag), p);
    }

    for (var j = 0; j <= rows; j++) {
      final y = j * spacing;
      final isHighlight = ((j + (phase * 10).floor()) % 13) == 0;
      p.color = isHighlight ? highlightColor : lineColor;
      canvas.drawLine(Offset(0, y), Offset(diag, y), p);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DiagonalGridPainter oldDelegate) {
    return oldDelegate.phase != phase ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.highlightColor != highlightColor;
  }
}

