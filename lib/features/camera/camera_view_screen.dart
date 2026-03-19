import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/glass_card.dart';

class CameraViewScreen extends StatefulWidget {
  const CameraViewScreen({
    super.key,
    required this.onOpenSnapshots,
  });

  final VoidCallback onOpenSnapshots;

  @override
  State<CameraViewScreen> createState() => _CameraViewScreenState();
}

class _CameraViewScreenState extends State<CameraViewScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  bool _front = false;
  bool _isRecording = false;

  final _faces = <_FaceBox>[
    _FaceBox(
      rect: Rect.fromLTWH(0.18, 0.22, 0.22, 0.18),
      label: 'John Doe ✓',
      color: kSuccess,
    ),
    _FaceBox(
      rect: Rect.fromLTWH(0.62, 0.36, 0.25, 0.20),
      label: 'Unknown ⚠',
      color: kDanger,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => _toast('Back (mock).'),
                    icon: const Icon(Icons.arrow_back_rounded),
                    color: kTextPrimary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Camera Feed',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                  ),
                  _QualityPill(strength: 0.82),
                  const SizedBox(width: 10),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: kSurface,
                          gradient: LinearGradient(
                            colors: [
                              kSurface,
                              kSurfaceLight.withValues(alpha: 0.85),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.videocam_rounded,
                            size: 74,
                            color: Colors.white.withValues(alpha: 0.10),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 12,
                        top: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: kDanger.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.16),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'LIVE',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                      color: kTextPrimary,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 0.4,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      AnimatedBuilder(
                        animation: _pulse,
                        builder: (context, _) {
                          return CustomPaint(
                            painter: _FaceOverlayPainter(
                              faces: _faces,
                              pulse: _pulse.value,
                            ),
                          );
                        },
                      ),
                      Positioned(
                        left: 12,
                        right: 12,
                        bottom: 12,
                        child: GlassCard(
                          borderRadius: 18,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  setState(() => _front = !_front);
                                  _toast(_front
                                      ? 'Front camera (mock).'
                                      : 'Back camera (mock).');
                                },
                                icon: const Icon(Icons.flip_camera_android_rounded),
                                color: kTextPrimary,
                              ),
                              const Spacer(),
                              _CaptureButton(
                                onPressed: () => _toast('Snapshot captured (mock).'),
                              ),
                              const SizedBox(width: 16),
                              _RecordButton(
                                isRecording: _isRecording,
                                onPressed: () {
                                  setState(() => _isRecording = !_isRecording);
                                  _toast(_isRecording
                                      ? 'Recording started (mock).'
                                      : 'Recording stopped (mock).');
                                },
                              ),
                              const Spacer(),
                              InkWell(
                                onTap: widget.onOpenSnapshots,
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: kSurfaceLight.withValues(alpha: 0.65),
                                    border: Border.all(
                                      color: Colors.white.withValues(alpha: 0.08),
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.photo_library_rounded,
                                    color: kTextPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QualityPill extends StatelessWidget {
  const _QualityPill({required this.strength});

  final double strength; // 0..1

  @override
  Widget build(BuildContext context) {
    final bars = (strength.clamp(0, 1) * 4).round().clamp(1, 4);
    final color = strength >= 0.75
        ? kSuccess
        : (strength >= 0.45 ? kWarning : kDanger);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: kSurfaceLight.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: kBorder.withValues(alpha: 0.7)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 4; i++) ...[
            Container(
              width: 4,
              height: 8 + i * 3,
              margin: const EdgeInsets.only(right: 3),
              decoration: BoxDecoration(
                color: i < bars ? color : kBorder.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
          const SizedBox(width: 6),
          Text(
            'HD',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: kTextSecondary,
                  fontWeight: FontWeight.w900,
                ),
          ),
        ],
      ),
    );
  }
}

class _CaptureButton extends StatelessWidget {
  const _CaptureButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 58,
        height: 58,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.16), width: 2),
          color: Colors.white.withValues(alpha: 0.08),
        ),
        child: Center(
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kTextPrimary.withValues(alpha: 0.92),
            ),
          ),
        ),
      ),
    );
  }
}

class _RecordButton extends StatelessWidget {
  const _RecordButton({
    required this.isRecording,
    required this.onPressed,
  });

  final bool isRecording;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.16),
            width: 2,
          ),
          color: Colors.white.withValues(alpha: 0.06),
        ),
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            width: isRecording ? 18 : 22,
            height: isRecording ? 18 : 22,
            decoration: BoxDecoration(
              color: kDanger,
              borderRadius: BorderRadius.circular(isRecording ? 5 : 999),
              boxShadow: [
                BoxShadow(
                  color: kDanger.withValues(alpha: 0.30),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FaceBox {
  const _FaceBox({
    required this.rect,
    required this.label,
    required this.color,
  });

  /// Relative rect in 0..1 coordinates within the preview.
  final Rect rect;
  final String label;
  final Color color;
}

class _FaceOverlayPainter extends CustomPainter {
  _FaceOverlayPainter({
    required this.faces,
    required this.pulse,
  });

  final List<_FaceBox> faces;
  final double pulse;

  @override
  void paint(Canvas canvas, Size size) {
    for (final f in faces) {
      final r = Rect.fromLTWH(
        f.rect.left * size.width,
        f.rect.top * size.height,
        f.rect.width * size.width,
        f.rect.height * size.height,
      );

      final border = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = f.color.withValues(alpha: 0.85);

      final glow = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..color = f.color.withValues(alpha: 0.10 + 0.10 * pulse);

      final rr = RRect.fromRectAndRadius(r, const Radius.circular(14));
      canvas.drawRRect(rr, glow);
      canvas.drawRRect(rr, border);

      final labelBg = Paint()
        ..color = kSurface.withValues(alpha: 0.72)
        ..style = PaintingStyle.fill;
      final textPainter = TextPainter(
        text: TextSpan(
          text: f.label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w800,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: size.width * 0.7);

      final padX = 10.0;
      final padY = 6.0;
      final labelRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          r.left,
          (r.bottom + 8).clamp(0, size.height - 24),
          textPainter.width + padX * 2,
          textPainter.height + padY * 2,
        ),
        const Radius.circular(999),
      );
      canvas.drawRRect(labelRect, labelBg);
      canvas.drawRRect(
        labelRect,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = f.color.withValues(alpha: 0.28),
      );
      textPainter.paint(
        canvas,
        Offset(labelRect.left + padX, labelRect.top + padY),
      );

      // Corner ticks (tech aesthetic).
      final tick = Paint()
        ..color = f.color.withValues(alpha: 0.85)
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round;
      final tickLen = math.min(r.width, r.height) * 0.18;
      canvas.drawLine(r.topLeft, r.topLeft + Offset(tickLen, 0), tick);
      canvas.drawLine(r.topLeft, r.topLeft + Offset(0, tickLen), tick);
      canvas.drawLine(r.topRight, r.topRight + Offset(-tickLen, 0), tick);
      canvas.drawLine(r.topRight, r.topRight + Offset(0, tickLen), tick);
      canvas.drawLine(r.bottomLeft, r.bottomLeft + Offset(tickLen, 0), tick);
      canvas.drawLine(r.bottomLeft, r.bottomLeft + Offset(0, -tickLen), tick);
      canvas.drawLine(r.bottomRight, r.bottomRight + Offset(-tickLen, 0), tick);
      canvas.drawLine(r.bottomRight, r.bottomRight + Offset(0, -tickLen), tick);
    }
  }

  @override
  bool shouldRepaint(covariant _FaceOverlayPainter oldDelegate) {
    return oldDelegate.pulse != pulse || oldDelegate.faces != faces;
  }
}

