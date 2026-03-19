import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;

    return _GradientButtonShell(
      enabled: enabled,
      fullWidth: fullWidth,
      gradient: const LinearGradient(
        colors: [kPrimary, kSecondary],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
      onTap: enabled ? onPressed : null,
      child: _ButtonContent(
        label: label,
        isLoading: isLoading,
        icon: icon,
        foregroundColor: kBackground,
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;

    return _OutlinedButtonShell(
      enabled: enabled,
      fullWidth: fullWidth,
      borderColor: kPrimary.withValues(alpha: enabled ? 1 : 0.35),
      backgroundColor: Colors.transparent,
      onTap: enabled ? onPressed : null,
      child: _ButtonContent(
        label: label,
        isLoading: isLoading,
        icon: icon,
        foregroundColor: kTextPrimary,
      ),
    );
  }
}

class DangerButton extends StatelessWidget {
  const DangerButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;

    return _FilledButtonShell(
      enabled: enabled,
      fullWidth: fullWidth,
      backgroundColor: kDanger.withValues(alpha: enabled ? 1 : 0.35),
      onTap: enabled ? onPressed : null,
      child: _ButtonContent(
        label: label,
        isLoading: isLoading,
        icon: icon,
        foregroundColor: kTextPrimary,
      ),
    );
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.label,
    required this.isLoading,
    required this.foregroundColor,
    this.icon,
  });

  final String label;
  final bool isLoading;
  final IconData? icon;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
          color: foregroundColor,
          fontWeight: FontWeight.w700,
        );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 180),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: isLoading
          ? SizedBox(
              key: const ValueKey('loading'),
              height: 18,
              width: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2.4,
                valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
              ),
            )
          : Row(
              key: const ValueKey('content'),
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 18, color: foregroundColor),
                  const SizedBox(width: 10),
                ],
                Text(label, style: textStyle),
              ],
            ),
    );
  }
}

class _GradientButtonShell extends StatelessWidget {
  const _GradientButtonShell({
    required this.child,
    required this.enabled,
    required this.gradient,
    required this.onTap,
    required this.fullWidth,
  });

  final Widget child;
  final bool enabled;
  final Gradient gradient;
  final VoidCallback? onTap;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : 0.55,
      child: SizedBox(
        width: fullWidth ? double.infinity : null,
        height: 52,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Ink(
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: kPrimary.withValues(alpha: 0.28),
                    blurRadius: 18,
                    spreadRadius: 1,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}

class _OutlinedButtonShell extends StatelessWidget {
  const _OutlinedButtonShell({
    required this.child,
    required this.enabled,
    required this.borderColor,
    required this.backgroundColor,
    required this.onTap,
    required this.fullWidth,
  });

  final Widget child;
  final bool enabled;
  final Color borderColor;
  final Color backgroundColor;
  final VoidCallback? onTap;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : 0.65,
      child: SizedBox(
        width: fullWidth ? double.infinity : null,
        height: 52,
        child: OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            backgroundColor: backgroundColor,
            foregroundColor: kTextPrimary,
            side: BorderSide(color: borderColor, width: 1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

class _FilledButtonShell extends StatelessWidget {
  const _FilledButtonShell({
    required this.child,
    required this.enabled,
    required this.backgroundColor,
    required this.onTap,
    required this.fullWidth,
  });

  final Widget child;
  final bool enabled;
  final Color backgroundColor;
  final VoidCallback? onTap;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : 0.65,
      child: SizedBox(
        width: fullWidth ? double.infinity : null,
        height: 52,
        child: FilledButton(
          onPressed: onTap,
          style: FilledButton.styleFrom(
            backgroundColor: backgroundColor,
            foregroundColor: kTextPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

