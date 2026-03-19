import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../services/mock_session.dart';

enum SignUpRole { user, admin }

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({
    super.key,
    required this.onCreatedAccount,
    required this.onGoToSignIn,
  });

  final VoidCallback onCreatedAccount;
  final VoidCallback onGoToSignIn;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameC = TextEditingController();
  final _emailC = TextEditingController();
  final _passC = TextEditingController();
  final _confirmC = TextEditingController();
  final _adminCodeC = TextEditingController();

  SignUpRole _role = SignUpRole.user;
  bool _acceptedTerms = false;
  bool _submitted = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameC.dispose();
    _emailC.dispose();
    _passC.dispose();
    _confirmC.dispose();
    _adminCodeC.dispose();
    super.dispose();
  }

  String? _validateName(String v) {
    final value = v.trim();
    if (!_submitted) return null;
    if (value.isEmpty) return 'Full name is required';
    if (value.length < 2) return 'Enter your full name';
    return null;
  }

  String? _validateEmail(String v) {
    final value = v.trim();
    if (!_submitted) return null;
    if (value.isEmpty) return 'Email is required';
    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value);
    if (!ok) return 'Enter a valid email';
    return null;
  }

  String? _validatePassword(String v) {
    if (!_submitted) return null;
    if (v.isEmpty) return 'Password is required';
    if (v.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  String? _validateConfirm(String v) {
    if (!_submitted) return null;
    if (v.isEmpty) return 'Confirm your password';
    if (v != _passC.text) return 'Passwords do not match';
    return null;
  }

  String? _validateAdminCode(String v) {
    if (!_submitted) return null;
    if (_role != SignUpRole.admin) return null;
    final value = v.trim();
    if (value.isEmpty) return 'Admin access code is required';
    if (value.length < 4) return 'Enter a valid admin access code';
    return null;
  }

  Future<void> _createAccount() async {
    setState(() => _submitted = true);
    final errors = <String?>[
      _validateName(_nameC.text),
      _validateEmail(_emailC.text),
      _validatePassword(_passC.text),
      _validateConfirm(_confirmC.text),
      _validateAdminCode(_adminCodeC.text),
    ];

    if (errors.any((e) => e != null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fix the highlighted fields.')),
      );
      return;
    }

    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please accept Terms & Privacy to continue.')),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _isLoading = false);
    MockSession.signIn(
      name: _nameC.text.trim(),
      email: _emailC.text.trim(),
      isAdmin: _role == SignUpRole.admin,
    );
    widget.onCreatedAccount();
  }

  void _showAdminInfo() {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: kSurface,
          title: const Text('Admin Access Code'),
          content: Text(
            'Admins require an access code to enable protected features.\n\n'
            'This will be verified in Phase 2 using Firebase / .env configuration.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: kTextSecondary,
                ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(
                'OK',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: kPrimary,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _roleSelector(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Role',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: kTextPrimary,
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: kSurfaceLight.withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: kBorder.withValues(alpha: 0.75)),
          ),
          child: Row(
            children: [
              Expanded(
                child: _RolePill(
                  label: 'User',
                  icon: Icons.person_rounded,
                  isSelected: _role == SignUpRole.user,
                  onTap: _isLoading
                      ? null
                      : () => setState(() => _role = SignUpRole.user),
                ),
              ),
              Expanded(
                child: _RolePill(
                  label: 'Admin',
                  icon: Icons.admin_panel_settings_rounded,
                  isSelected: _role == SignUpRole.admin,
                  onTap: _isLoading
                      ? null
                      : () => setState(() => _role = SignUpRole.admin),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: GlassCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Create Account',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Set up your HomeSec profile to start monitoring and control.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: kTextSecondary,
                          ),
                    ),
                    const SizedBox(height: 18),
                    CustomTextField(
                      controller: _nameC,
                      label: 'Full Name',
                      hintText: 'Juan Dela Cruz',
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      prefixIcon: Icons.badge_rounded,
                      enabled: !_isLoading,
                      validator: _validateName,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 14),
                    CustomTextField(
                      controller: _emailC,
                      label: 'Email',
                      hintText: 'you@example.com',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      prefixIcon: Icons.email_rounded,
                      enabled: !_isLoading,
                      validator: _validateEmail,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 14),
                    CustomTextField(
                      controller: _passC,
                      label: 'Password',
                      hintText: 'Create a password',
                      isPassword: true,
                      textInputAction: TextInputAction.next,
                      prefixIcon: Icons.lock_rounded,
                      enabled: !_isLoading,
                      validator: _validatePassword,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 14),
                    CustomTextField(
                      controller: _confirmC,
                      label: 'Confirm Password',
                      hintText: 'Re-enter password',
                      isPassword: true,
                      textInputAction: TextInputAction.next,
                      prefixIcon: Icons.lock_outline_rounded,
                      enabled: !_isLoading,
                      validator: _validateConfirm,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 16),
                    _roleSelector(context),
                    if (_role == SignUpRole.admin) ...[
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                              controller: _adminCodeC,
                              label: 'Admin Access Code',
                              hintText: 'Enter admin code',
                              keyboardType: TextInputType.visiblePassword,
                              textInputAction: TextInputAction.done,
                              prefixIcon: Icons.vpn_key_rounded,
                              enabled: !_isLoading,
                              validator: _validateAdminCode,
                              onChanged: (_) => setState(() {}),
                            ),
                          ),
                          const SizedBox(width: 10),
                          IconButton(
                            tooltip: 'What is this?',
                            onPressed: _isLoading ? null : _showAdminInfo,
                            icon: Icon(
                              Icons.info_outline_rounded,
                              color: kPrimary.withValues(alpha: 0.95),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Checkbox(
                          value: _acceptedTerms,
                          onChanged: _isLoading
                              ? null
                              : (v) => setState(() => _acceptedTerms = v ?? false),
                          activeColor: kPrimary,
                          checkColor: kBackground,
                          side: BorderSide(
                            color: kBorder.withValues(alpha: 0.9),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: _isLoading
                                ? null
                                : () => setState(() {
                                      _acceptedTerms = !_acceptedTerms;
                                    }),
                            child: Text(
                              'I agree to the Terms & Privacy',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: kTextSecondary,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    PrimaryButton(
                      label: 'Create Account',
                      icon: Icons.person_add_alt_1_rounded,
                      isLoading: _isLoading,
                      onPressed: _isLoading ? null : _createAccount,
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: TextButton(
                        onPressed: _isLoading ? null : widget.onGoToSignIn,
                        child: Text(
                          'Already have an account? Sign In',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: kPrimary,
                                fontWeight: FontWeight.w800,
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
    );
  }
}

class _RolePill extends StatelessWidget {
  const _RolePill({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bg = isSelected ? kPrimary.withValues(alpha: 0.18) : Colors.transparent;
    final border = isSelected
        ? kPrimary.withValues(alpha: 0.55)
        : Colors.white.withValues(alpha: 0.08);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border, width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? kPrimary : kTextSecondary,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: isSelected ? kTextPrimary : kTextSecondary,
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

