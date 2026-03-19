import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/glass_card.dart';

class SmartLightControlCard extends StatelessWidget {
  const SmartLightControlCard({
    super.key,
    required this.isOn,
    required this.brightness,
    required this.zones,
    required this.selectedZone,
    required this.onToggle,
    required this.onBrightnessChanged,
    required this.onZoneSelected,
  });

  final bool isOn;
  final double brightness; // 0..100
  final List<String> zones;
  final String selectedZone;
  final ValueChanged<bool> onToggle;
  final ValueChanged<double> onBrightnessChanged;
  final ValueChanged<String> onZoneSelected;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_rounded,
                color: isOn ? kPrimary : kTextSecondary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Smart Lights',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
              Switch(
                value: isOn,
                onChanged: onToggle,
                activeThumbColor: kPrimary,
                activeTrackColor: kPrimary.withValues(alpha: 0.28),
                inactiveThumbColor: kTextSecondary,
                inactiveTrackColor: kBorder.withValues(alpha: 0.55),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Brightness',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: kTextPrimary,
                  fontWeight: FontWeight.w800,
                ),
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: kPrimary.withValues(alpha: 0.85),
              inactiveTrackColor: kBorder.withValues(alpha: 0.65),
              thumbColor: kPrimary,
              overlayColor: kPrimary.withValues(alpha: 0.15),
              valueIndicatorColor: kSurfaceLight,
            ),
            child: Slider(
              value: brightness.clamp(0, 100),
              min: 0,
              max: 100,
              divisions: 100,
              onChanged: isOn ? onBrightnessChanged : null,
              label: '${brightness.round()}%',
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Zone',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: kTextPrimary,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: zones.map((z) {
              final selected = z == selectedZone;
              return InkWell(
                onTap: () => onZoneSelected(z),
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
                    z,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: selected ? kTextPrimary : kTextSecondary,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

