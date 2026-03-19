import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/glass_card.dart';
import 'recordings_screen.dart';

class RecordingPlayerScreen extends StatelessWidget {
  const RecordingPlayerScreen({
    super.key,
    required this.item,
  });

  final RecordingItem item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kBackground,
        foregroundColor: kTextPrimary,
        title: const Text('Player'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              GlassCard(
                borderRadius: 18,
                padding: const EdgeInsets.all(10),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: kSurfaceLight.withValues(alpha: 0.70),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                    child: Stack(
                      children: [
                        Center(
                          child: Icon(
                            Icons.movie_rounded,
                            size: 70,
                            color: Colors.white.withValues(alpha: 0.14),
                          ),
                        ),
                        Center(
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: kPrimary.withValues(alpha: 0.18),
                              border: Border.all(
                                color: kPrimary.withValues(alpha: 0.45),
                              ),
                            ),
                            child: Icon(
                              Icons.play_arrow_rounded,
                              color: kTextPrimary,
                              size: 32,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              GlassCard(
                borderRadius: 18,
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${item.duration} • ${item.fileSize} • ${item.modeLabel} Mode',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: kTextSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: 0.35,
                        minHeight: 10,
                        backgroundColor: kBorder.withValues(alpha: 0.55),
                        valueColor:
                            AlwaysStoppedAnimation<Color>(kPrimary.withValues(alpha: 0.85)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          '00:12',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: kTextSecondary,
                              ),
                        ),
                        const Spacer(),
                        Text(
                          item.duration,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: kTextSecondary,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      label: 'Download',
                      icon: Icons.download_rounded,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Download (mock).')),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DangerButton(
                      label: 'Delete',
                      icon: Icons.delete_outline_rounded,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Delete (mock).')),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

