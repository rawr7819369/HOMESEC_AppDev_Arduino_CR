import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hintText,
    this.keyboardType,
    this.textInputAction,
    this.prefixIcon,
    this.isPassword = false,
    this.validator,
    this.onChanged,
    this.enabled = true,
  });

  final TextEditingController controller;
  final String label;
  final String? hintText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final IconData? prefixIcon;
  final bool isPassword;
  final String? Function(String value)? validator;
  final ValueChanged<String>? onChanged;
  final bool enabled;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscure = true;
  String? _errorText;

  void _revalidate(String value) {
    final err = widget.validator?.call(value);
    if (err != _errorText) {
      setState(() => _errorText = err);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPassword = widget.isPassword;
    final focusGlow = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: kPrimary.withValues(alpha: 0.85), width: 1),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: kTextPrimary,
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: widget.controller,
          enabled: widget.enabled,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          obscureText: isPassword ? _obscure : false,
          onChanged: (v) {
            widget.onChanged?.call(v);
            _revalidate(v);
          },
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: kTextSecondary.withValues(alpha: 0.85),
                ),
            prefixIcon: widget.prefixIcon == null
                ? null
                : Icon(widget.prefixIcon, color: kTextSecondary),
            suffixIcon: isPassword
                ? IconButton(
                    tooltip: _obscure ? 'Show password' : 'Hide password',
                    onPressed: () => setState(() => _obscure = !_obscure),
                    icon: Icon(
                      _obscure ? Icons.visibility : Icons.visibility_off,
                      color: kTextSecondary,
                    ),
                  )
                : null,
            filled: true,
            fillColor: kSurfaceLight.withValues(alpha: 0.92),
            errorText: _errorText,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: kBorder.withValues(alpha: 0.8)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: kBorder.withValues(alpha: 0.8)),
            ),
            focusedBorder: focusGlow,
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: kDanger.withValues(alpha: 0.9)),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: kDanger.withValues(alpha: 0.9)),
            ),
          ),
        ),
      ],
    );
  }
}

