import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/glass_card.dart';

enum SecurityMode { visitor, secure }

class SecurityModeToggleCard extends StatelessWidget {
  const SecurityModeToggleCard({
    super.key,
    required this.mode,
    required this.onChanged,
  });

  final SecurityMode mode;
  final ValueChanged<SecurityMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final isVisitor = mode == SecurityMode.visitor;
    final activeColor = isVisitor ? kSuccess : kDanger;

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isVisitor ? Icons.lock_open_rounded : Icons.lock_rounded,
                color: activeColor,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Security Mode',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
              _PillToggle(
                mode: mode,
                onChanged: onChanged,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            isVisitor ? 'VISITOR MODE' : 'SECURE MODE',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: activeColor,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.35,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            isVisitor ? 'Allow known visitors' : 'High security active',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: kTextSecondary,
                ),
          ),
        ],
      ),
    );
  }
}

class _PillToggle extends StatelessWidget {
  const _PillToggle({
    required this.mode,
    required this.onChanged,
  });

  final SecurityMode mode;
  final ValueChanged<SecurityMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const w = 160.0;
        const h = 38.0;
        final isVisitor = mode == SecurityMode.visitor;

        return SizedBox(
          width: w,
          height: h,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: kSurfaceLight.withValues(alpha: 0.65),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: kBorder.withValues(alpha: 0.7)),
            ),
            child: Stack(
              children: [
                AnimatedAlign(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  alignment:
                      isVisitor ? Alignment.centerLeft : Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Container(
                      width: (w - 8) / 2,
                      height: h - 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        gradient: LinearGradient(
                          colors: isVisitor
                              ? [
                                  kSuccess.withValues(alpha: 0.55),
                                  kSuccess.withValues(alpha: 0.18),
                                ]
                              : [
                                  kDanger.withValues(alpha: 0.55),
                                  kDanger.withValues(alpha: 0.18),
                                ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: (isVisitor ? kSuccess : kDanger)
                                .withValues(alpha: 0.22),
                            blurRadius: 14,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(999),
                        onTap: () => onChanged(SecurityMode.visitor),
                        child: Center(
                          child: Text(
                            'Visitor',
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                  color: isVisitor ? kTextPrimary : kTextSecondary,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(999),
                        onTap: () => onChanged(SecurityMode.secure),
                        child: Center(
                          child: Text(
                            'Secure',
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                  color: !isVisitor ? kTextPrimary : kTextSecondary,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

