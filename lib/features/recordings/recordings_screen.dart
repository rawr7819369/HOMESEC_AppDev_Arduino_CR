import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/glass_card.dart';

enum RecordingRange { today, week, month }

class RecordingItem {
  const RecordingItem({
    required this.id,
    required this.title,
    required this.duration,
    required this.fileSize,
    required this.modeLabel,
    required this.range,
  });

  final String id;
  final String title;
  final String duration;
  final String fileSize;
  final String modeLabel;
  final RecordingRange range;
}

class RecordingsScreen extends StatefulWidget {
  const RecordingsScreen({
    super.key,
    required this.onOpenRecording,
  });

  final void Function(RecordingItem item) onOpenRecording;

  @override
  State<RecordingsScreen> createState() => _RecordingsScreenState();
}

class _RecordingsScreenState extends State<RecordingsScreen> {
  RecordingRange _range = RecordingRange.today;
  final _searchC = TextEditingController();

  final List<RecordingItem> _all = const [
    RecordingItem(
      id: 'r1',
      title: 'Recording — Mar 19, 2026 10:42 PM',
      duration: '00:18',
      fileSize: '12.4 MB',
      modeLabel: 'Secure',
      range: RecordingRange.today,
    ),
    RecordingItem(
      id: 'r2',
      title: 'Recording — Mar 19, 2026 09:58 PM',
      duration: '01:04',
      fileSize: '48.1 MB',
      modeLabel: 'Visitor',
      range: RecordingRange.today,
    ),
    RecordingItem(
      id: 'r3',
      title: 'Recording — Mar 16, 2026 07:11 PM',
      duration: '00:33',
      fileSize: '21.9 MB',
      modeLabel: 'Secure',
      range: RecordingRange.week,
    ),
    RecordingItem(
      id: 'r4',
      title: 'Recording — Mar 02, 2026 08:02 PM',
      duration: '00:22',
      fileSize: '15.3 MB',
      modeLabel: 'Visitor',
      range: RecordingRange.month,
    ),
  ];

  @override
  void dispose() {
    _searchC.dispose();
    super.dispose();
  }

  List<RecordingItem> get _filtered {
    final q = _searchC.text.trim().toLowerCase();
    return _all
        .where((r) => _range == RecordingRange.month || r.range == _range)
        .where((r) => q.isEmpty || r.title.toLowerCase().contains(q))
        .toList();
  }

  void _showMenu(RecordingItem item) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(12),
          child: GlassCard(
            borderRadius: 18,
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _SheetAction(
                  icon: Icons.play_arrow_rounded,
                  label: 'Play',
                  onTap: () {
                    Navigator.of(ctx).pop();
                    widget.onOpenRecording(item);
                  },
                ),
                _SheetAction(
                  icon: Icons.download_rounded,
                  label: 'Download',
                  onTap: () {
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Download (mock).')),
                    );
                  },
                ),
                _SheetAction(
                  icon: Icons.delete_outline_rounded,
                  label: 'Delete',
                  danger: true,
                  onTap: () {
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Delete (mock).')),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kBackground,
        foregroundColor: kTextPrimary,
        title: const Text('Recordings'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
              child: Row(
                children: [
                  Expanded(
                    child: _RangeBar(
                      value: _range,
                      onChanged: (v) => setState(() => _range = v),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: TextField(
                controller: _searchC,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search recordings...',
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
            Expanded(
              child: items.isEmpty
                  ? _EmptyState(
                      title: 'No recordings found',
                      subtitle: 'Recordings will appear here once captured.',
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      itemCount: items.length,
                      itemBuilder: (context, i) {
                        final item = items[i];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: InkWell(
                            onTap: () => widget.onOpenRecording(item),
                            borderRadius: BorderRadius.circular(18),
                            child: GlassCard(
                              borderRadius: 18,
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  Container(
                                    width: 96,
                                    height: 64,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: kSurfaceLight.withValues(alpha: 0.70),
                                      border: Border.all(
                                        color:
                                            Colors.white.withValues(alpha: 0.08),
                                      ),
                                    ),
                                    child: Stack(
                                      children: [
                                        Center(
                                          child: Icon(
                                            Icons.videocam_rounded,
                                            color:
                                                Colors.white.withValues(alpha: 0.12),
                                            size: 34,
                                          ),
                                        ),
                                        Center(
                                          child: Container(
                                            width: 32,
                                            height: 32,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color:
                                                  kPrimary.withValues(alpha: 0.18),
                                              border: Border.all(
                                                color:
                                                    kPrimary.withValues(alpha: 0.45),
                                              ),
                                            ),
                                            child: Icon(
                                              Icons.play_arrow_rounded,
                                              color: kTextPrimary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(fontWeight: FontWeight.w900),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          '${item.duration} • ${item.fileSize} • ${item.modeLabel} Mode',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                color: kTextSecondary,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'More',
                                    onPressed: () => _showMenu(item),
                                    icon: Icon(
                                      Icons.more_vert_rounded,
                                      color: kTextSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RangeBar extends StatelessWidget {
  const _RangeBar({required this.value, required this.onChanged});

  final RecordingRange value;
  final ValueChanged<RecordingRange> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget chip(String label, RecordingRange v) {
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

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          chip('Today', RecordingRange.today),
          const SizedBox(width: 10),
          chip('This Week', RecordingRange.week),
          const SizedBox(width: 10),
          chip('This Month', RecordingRange.month),
        ],
      ),
    );
  }
}

class _SheetAction extends StatelessWidget {
  const _SheetAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final color = danger ? kDanger : kTextPrimary;
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: color),
      title: Text(
        label,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w900,
              color: color,
            ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Center(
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
                  Icons.video_library_outlined,
                  size: 64,
                  color: kPrimary.withValues(alpha: 0.85),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: kTextSecondary,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

