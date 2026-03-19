import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/glass_card.dart';
import 'admin_guard.dart';

enum FaceRelation { family, staff, visitor, contractor }
enum AccessLevel { full, daytime, custom }

class FaceRegistrationScreen extends StatefulWidget {
  const FaceRegistrationScreen({super.key});

  @override
  State<FaceRegistrationScreen> createState() => _FaceRegistrationScreenState();
}

class _FaceRegistrationScreenState extends State<FaceRegistrationScreen> {
  int _step = 0;

  // Step 1
  bool _hasPhoto = false;

  // Step 2
  final _nameC = TextEditingController();
  final _phoneC = TextEditingController();
  final _notesC = TextEditingController();
  FaceRelation _relation = FaceRelation.family;
  AccessLevel _access = AccessLevel.full;

  bool _submitted = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameC.dispose();
    _phoneC.dispose();
    _notesC.dispose();
    super.dispose();
  }

  String? _validateName(String v) {
    if (!_submitted) return null;
    if (v.trim().isEmpty) return 'Full name is required';
    if (v.trim().length < 2) return 'Enter a valid name';
    return null;
  }

  Future<void> _register() async {
    setState(() => _submitted = true);

    if (!_hasPhoto) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please capture or upload a photo.')),
      );
      return;
    }
    if (_validateName(_nameC.text) != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fix the highlighted fields.')),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _isLoading = false);

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: kSurface,
        title: const Text('Registered'),
        content: Row(
          children: [
            Icon(Icons.check_circle_rounded, color: kSuccess, size: 28),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Face registered successfully (mock).',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: kTextSecondary,
                    ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).pop();
            },
            child: Text(
              'Done',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: kPrimary,
                    fontWeight: FontWeight.w900,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AdminGuard(
      child: Scaffold(
        backgroundColor: kBackground,
        appBar: AppBar(
          backgroundColor: kBackground,
          foregroundColor: kTextPrimary,
          title: const Text('Register Face'),
        ),
        body: SafeArea(
          child: Stepper(
            currentStep: _step,
            onStepTapped: (i) => setState(() => _step = i),
            controlsBuilder: (context, details) {
              final isLast = _step == 2;
              return Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: PrimaryButton(
                        label: isLast ? 'Register Face' : 'Continue',
                        icon: isLast ? Icons.check_rounded : Icons.arrow_forward_rounded,
                        isLoading: _isLoading,
                        onPressed: _isLoading
                            ? null
                            : () {
                                if (isLast) {
                                  _register();
                                  return;
                                }
                                setState(() => _step = (_step + 1).clamp(0, 2));
                              },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SecondaryButton(
                        label: _step == 0 ? 'Cancel' : 'Back',
                        icon: Icons.arrow_back_rounded,
                        onPressed: _isLoading
                            ? null
                            : () {
                                if (_step == 0) {
                                  Navigator.of(context).pop();
                                  return;
                                }
                                setState(() => _step = (_step - 1).clamp(0, 2));
                              },
                      ),
                    ),
                  ],
                ),
              );
            },
            steps: [
              Step(
                title: const Text('Photo'),
                subtitle: const Text('Capture or upload'),
                isActive: _step >= 0,
                content: _StepPhoto(
                  hasPhoto: _hasPhoto,
                  onCapture: () => setState(() => _hasPhoto = true),
                  onUpload: () => setState(() => _hasPhoto = true),
                ),
              ),
              Step(
                title: const Text('Details'),
                subtitle: const Text('Name, relation, access'),
                isActive: _step >= 1,
                content: _StepDetails(
                  nameC: _nameC,
                  phoneC: _phoneC,
                  notesC: _notesC,
                  relation: _relation,
                  access: _access,
                  submitted: _submitted,
                  onRelationChanged: (v) => setState(() => _relation = v),
                  onAccessChanged: (v) => setState(() => _access = v),
                  validateName: _validateName,
                  enabled: !_isLoading,
                ),
              ),
              Step(
                title: const Text('Confirm'),
                subtitle: const Text('Review and register'),
                isActive: _step >= 2,
                content: _StepConfirm(
                  hasPhoto: _hasPhoto,
                  name: _nameC.text.trim().isEmpty ? '—' : _nameC.text.trim(),
                  relation: _relation,
                  access: _access,
                  phone: _phoneC.text.trim().isEmpty ? '—' : _phoneC.text.trim(),
                  notes: _notesC.text.trim().isEmpty ? '—' : _notesC.text.trim(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepPhoto extends StatelessWidget {
  const _StepPhoto({
    required this.hasPhoto,
    required this.onCapture,
    required this.onUpload,
  });

  final bool hasPhoto;
  final VoidCallback onCapture;
  final VoidCallback onUpload;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassCard(
          borderRadius: 18,
          padding: const EdgeInsets.all(10),
          child: AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: kSurfaceLight.withValues(alpha: 0.70),
                border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      hasPhoto ? Icons.check_circle_rounded : Icons.photo_camera_rounded,
                      size: 64,
                      color: (hasPhoto ? kSuccess : kPrimary).withValues(alpha: 0.85),
                    ),
                  ),
                  // Alignment guide (oval).
                  Center(
                    child: Container(
                      width: 190,
                      height: 240,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.10),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    right: 12,
                    bottom: 12,
                    child: Text(
                      'Align face within the frame',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: kTextSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: PrimaryButton(
                label: 'Capture',
                icon: Icons.camera_alt_rounded,
                onPressed: onCapture,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SecondaryButton(
                label: 'Upload',
                icon: Icons.photo_library_rounded,
                onPressed: onUpload,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StepDetails extends StatelessWidget {
  const _StepDetails({
    required this.nameC,
    required this.phoneC,
    required this.notesC,
    required this.relation,
    required this.access,
    required this.onRelationChanged,
    required this.onAccessChanged,
    required this.validateName,
    required this.submitted,
    required this.enabled,
  });

  final TextEditingController nameC;
  final TextEditingController phoneC;
  final TextEditingController notesC;
  final FaceRelation relation;
  final AccessLevel access;
  final ValueChanged<FaceRelation> onRelationChanged;
  final ValueChanged<AccessLevel> onAccessChanged;
  final String? Function(String v) validateName;
  final bool submitted;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomTextField(
          controller: nameC,
          label: 'Full Name',
          hintText: 'Enter name',
          prefixIcon: Icons.badge_rounded,
          enabled: enabled,
          validator: validateName,
          onChanged: (_) {},
        ),
        const SizedBox(height: 12),
        _Dropdown<FaceRelation>(
          label: 'Relation/Role',
          value: relation,
          items: FaceRelation.values,
          labelFor: (v) => switch (v) {
            FaceRelation.family => 'Family',
            FaceRelation.staff => 'Staff',
            FaceRelation.visitor => 'Visitor',
            FaceRelation.contractor => 'Contractor',
          },
          onChanged: enabled ? onRelationChanged : null,
          icon: Icons.group_rounded,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          controller: phoneC,
          label: 'Phone (optional)',
          hintText: '+63...',
          prefixIcon: Icons.phone_rounded,
          enabled: enabled,
          onChanged: (_) {},
        ),
        const SizedBox(height: 12),
        CustomTextField(
          controller: notesC,
          label: 'Notes (optional)',
          hintText: 'Extra notes',
          prefixIcon: Icons.notes_rounded,
          enabled: enabled,
          onChanged: (_) {},
        ),
        const SizedBox(height: 12),
        _Dropdown<AccessLevel>(
          label: 'Access level',
          value: access,
          items: AccessLevel.values,
          labelFor: (v) => switch (v) {
            AccessLevel.full => 'Full Access',
            AccessLevel.daytime => 'Daytime Only',
            AccessLevel.custom => 'Custom',
          },
          onChanged: enabled ? onAccessChanged : null,
          icon: Icons.lock_open_rounded,
        ),
        if (submitted && validateName(nameC.text) != null) ...[
          const SizedBox(height: 8),
          Text(
            validateName(nameC.text)!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: kDanger,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ],
    );
  }
}

class _StepConfirm extends StatelessWidget {
  const _StepConfirm({
    required this.hasPhoto,
    required this.name,
    required this.relation,
    required this.access,
    required this.phone,
    required this.notes,
  });

  final bool hasPhoto;
  final String name;
  final FaceRelation relation;
  final AccessLevel access;
  final String phone;
  final String notes;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Summary',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: (hasPhoto ? kSuccess : kPrimary).withValues(alpha: 0.14),
                  border: Border.all(
                    color: (hasPhoto ? kSuccess : kPrimary).withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(
                  hasPhoto ? Icons.check_circle_rounded : Icons.photo_rounded,
                  color: hasPhoto ? kSuccess : kPrimary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  name,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _Line(label: 'Relation', value: _relationLabel(relation)),
          _Line(label: 'Access', value: _accessLabel(access)),
          _Line(label: 'Phone', value: phone),
          _Line(label: 'Notes', value: notes),
        ],
      ),
    );
  }

  String _relationLabel(FaceRelation r) => switch (r) {
        FaceRelation.family => 'Family',
        FaceRelation.staff => 'Staff',
        FaceRelation.visitor => 'Visitor',
        FaceRelation.contractor => 'Contractor',
      };

  String _accessLabel(AccessLevel a) => switch (a) {
        AccessLevel.full => 'Full Access',
        AccessLevel.daytime => 'Daytime Only',
        AccessLevel.custom => 'Custom',
      };
}

class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: kTextSecondary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: kTextPrimary,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}

class _Dropdown<T> extends StatelessWidget {
  const _Dropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.labelFor,
    required this.onChanged,
    required this.icon,
  });

  final String label;
  final T value;
  final List<T> items;
  final String Function(T v) labelFor;
  final ValueChanged<T>? onChanged;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: kTextPrimary,
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: kSurfaceLight.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: kBorder.withValues(alpha: 0.8)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Icon(icon, color: kTextSecondary),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<T>(
                    value: value,
                    dropdownColor: kSurface,
                    iconEnabledColor: kTextSecondary,
                    items: items
                        .map(
                          (e) => DropdownMenuItem<T>(
                            value: e,
                            child: Text(
                              labelFor(e),
                              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                    color: kTextPrimary,
                                    fontWeight: FontWeight.w800,
                                  ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: onChanged == null ? null : (v) => onChanged!(v as T),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

