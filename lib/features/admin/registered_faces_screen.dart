import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/glass_card.dart';
import '../../services/mock_session.dart';
import 'admin_guard.dart';
import 'face_detail_screen.dart';
import 'face_registration_screen.dart';

enum FaceFilter { all, active, disabled }

class FaceItem {
  const FaceItem({
    required this.id,
    required this.name,
    required this.relation,
    required this.isActive,
  });

  final String id;
  final String name;
  final String relation;
  final bool isActive;
}

class RegisteredFacesScreen extends StatefulWidget {
  const RegisteredFacesScreen({super.key});

  @override
  State<RegisteredFacesScreen> createState() => _RegisteredFacesScreenState();
}

class _RegisteredFacesScreenState extends State<RegisteredFacesScreen> {
  FaceFilter _filter = FaceFilter.all;
  final _searchC = TextEditingController();

  final List<FaceItem> _faces = const [
    FaceItem(id: 'f1', name: 'John Doe', relation: 'Family', isActive: true),
    FaceItem(id: 'f2', name: 'Maria Santos', relation: 'Staff', isActive: true),
    FaceItem(id: 'f3', name: 'Alex Cruz', relation: 'Visitor', isActive: true),
    FaceItem(id: 'f4', name: 'Contractor 02', relation: 'Contractor', isActive: false),
  ];

  @override
  void dispose() {
    _searchC.dispose();
    super.dispose();
  }

  List<FaceItem> get _filtered {
    final q = _searchC.text.trim().toLowerCase();
    return _faces
        .where((f) {
          return switch (_filter) {
            FaceFilter.all => true,
            FaceFilter.active => f.isActive,
            FaceFilter.disabled => !f.isActive,
          };
        })
        .where((f) => q.isEmpty || f.name.toLowerCase().contains(q))
        .toList();
  }

  void _openFace(FaceItem face) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FaceDetailScreen(face: face),
      ),
    );
  }

  void _openRegistration() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const FaceRegistrationScreen(),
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
          title: const Text('Registered Faces'),
        ),
        floatingActionButton: ValueListenableBuilder<MockUser?>(
          valueListenable: MockSession.currentUser,
          builder: (context, user, _) {
            final isAdmin = user?.isAdmin == true;
            return FloatingActionButton(
              onPressed: isAdmin ? _openRegistration : null,
              backgroundColor: kPrimary,
              foregroundColor: kBackground,
              child: const Icon(Icons.add_rounded),
            );
          },
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
                child: TextField(
                  controller: _searchC,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search faces...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    filled: true,
                    fillColor: kSurfaceLight.withValues(alpha: 0.85),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: kBorder.withValues(alpha: 0.8)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: kBorder.withValues(alpha: 0.8)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide:
                          BorderSide(color: kPrimary.withValues(alpha: 0.85)),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: _FilterBar(
                  value: _filter,
                  onChanged: (v) => setState(() => _filter = v),
                ),
              ),
              Expanded(
                child: _filtered.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 520),
                            child: GlassCard(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.groups_outlined,
                                    size: 64,
                                    color: kPrimary.withValues(alpha: 0.85),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'No faces found',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(fontWeight: FontWeight.w900),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Register a new face to begin.',
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(color: kTextSecondary),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.95,
                        ),
                        itemCount: _filtered.length,
                        itemBuilder: (context, i) {
                          final face = _filtered[i];
                          return _FaceCard(
                            face: face,
                            onTap: () => _openFace(face),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({required this.value, required this.onChanged});

  final FaceFilter value;
  final ValueChanged<FaceFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget chip(String label, FaceFilter v) {
      final selected = value == v;
      return InkWell(
        onTap: () => onChanged(v),
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: selected
                ? kPrimary.withValues(alpha: 0.16)
                : kSurfaceLight.withValues(alpha: 0.55),
            border: Border.all(
              color: selected
                  ? kPrimary.withValues(alpha: 0.55)
                  : kBorder.withValues(alpha: 0.7),
            ),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: selected ? kTextPrimary : kTextSecondary,
                  fontWeight: FontWeight.w900,
                ),
          ),
        ),
      );
    }

    return Row(
      children: [
        chip('All', FaceFilter.all),
        const SizedBox(width: 10),
        chip('Active', FaceFilter.active),
        const SizedBox(width: 10),
        chip('Disabled', FaceFilter.disabled),
      ],
    );
  }
}

class _FaceCard extends StatelessWidget {
  const _FaceCard({required this.face, required this.onTap});

  final FaceItem face;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final statusColor = face.isActive ? kSuccess : kTextSecondary;
    final initials =
        face.name.split(' ').take(2).map((e) => e.isEmpty ? '' : e[0]).join();

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: GlassCard(
        borderRadius: 18,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kPrimary.withValues(alpha: 0.14),
                  border: Border.all(color: kPrimary.withValues(alpha: 0.35)),
                ),
                child: Center(
                  child: Text(
                    initials.toUpperCase(),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              face.name,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              face.relation,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: kTextSecondary,
                  ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: statusColor.withValues(alpha: 0.35)),
              ),
              child: Text(
                face.isActive ? 'ACTIVE' : 'DISABLED',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.25,
                      fontSize: 11,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

