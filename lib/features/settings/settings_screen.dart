import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/glass_card.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Notifications
  bool _pushNotifs = true;
  bool _alertSound = true;
  bool _alertVibration = true;
  TimeOfDay _quietStart = const TimeOfDay(hour: 22, minute: 0);
  TimeOfDay _quietEnd = const TimeOfDay(hour: 7, minute: 0);

  // Security
  String _defaultMode = 'Visitor';
  bool _autoArm = false;
  double _sensitivity = 0.6; // Low..High

  // Device
  String _deviceName = 'HomeSec Device';
  String _firmware = 'v0.9.0 (mock)';
  String _lastSync = 'Today • 10:43 PM';

  // App
  bool _darkMode = true;
  String _language = 'English';

  Future<void> _pickQuietHours() async {
    final start = await showTimePicker(
      context: context,
      initialTime: _quietStart,
      helpText: 'Quiet hours start',
    );
    if (!mounted) return;
    if (start == null) return;

    final end = await showTimePicker(
      context: context,
      initialTime: _quietEnd,
      helpText: 'Quiet hours end',
    );
    if (!mounted) return;
    if (end == null) return;

    setState(() {
      _quietStart = start;
      _quietEnd = end;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Quiet hours set: ${_fmt(start)}–${_fmt(end)} (mock).'),
      ),
    );
  }

  String _fmt(TimeOfDay t) {
    final h = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final m = t.minute.toString().padLeft(2, '0');
    final p = t.period == DayPeriod.am ? 'AM' : 'PM';
    return '$h:$m $p';
  }

  String get _sensitivityLabel {
    if (_sensitivity < 0.34) return 'Low';
    if (_sensitivity < 0.67) return 'Medium';
    return 'High';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kBackground,
        foregroundColor: kTextPrimary,
        title: const Text('Settings'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          children: [
            _Section(
              title: 'Notifications',
              children: [
                _SwitchTile(
                  title: 'Push notifications',
                  subtitle: 'Receive alerts and updates',
                  value: _pushNotifs,
                  onChanged: (v) => setState(() => _pushNotifs = v),
                ),
                _SwitchTile(
                  title: 'Alert sound',
                  subtitle: 'Play sound for alerts',
                  value: _alertSound,
                  onChanged: (v) => setState(() => _alertSound = v),
                ),
                _SwitchTile(
                  title: 'Alert vibration',
                  subtitle: 'Vibrate on alert notifications',
                  value: _alertVibration,
                  onChanged: (v) => setState(() => _alertVibration = v),
                ),
                _ActionTile(
                  title: 'Quiet hours',
                  subtitle: '${_fmt(_quietStart)} – ${_fmt(_quietEnd)}',
                  icon: Icons.schedule_rounded,
                  onTap: _pickQuietHours,
                ),
              ],
            ),
            const SizedBox(height: 14),
            _Section(
              title: 'Security',
              children: [
                _DropdownTile<String>(
                  title: 'Default mode',
                  subtitle: 'Choose the default security mode',
                  icon: Icons.shield_rounded,
                  value: _defaultMode,
                  items: const ['Visitor', 'Secure'],
                  onChanged: (v) => setState(() => _defaultMode = v),
                ),
                _SwitchTile(
                  title: 'Auto-arm schedule',
                  subtitle: 'Automatically arm based on schedule',
                  value: _autoArm,
                  onChanged: (v) => setState(() => _autoArm = v),
                ),
                _SliderTile(
                  title: 'Sensitivity',
                  subtitle: _sensitivityLabel,
                  icon: Icons.tune_rounded,
                  value: _sensitivity,
                  onChanged: (v) => setState(() => _sensitivity = v),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _Section(
              title: 'Device',
              children: [
                _ActionTile(
                  title: 'Device name',
                  subtitle: _deviceName,
                  icon: Icons.devices_rounded,
                  onTap: () async {
                    final c = TextEditingController(text: _deviceName);
                    final messenger = ScaffoldMessenger.of(context);
                    final updated = await showDialog<String>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        backgroundColor: kSurface,
                        title: const Text('Device name'),
                        content: TextField(
                          controller: c,
                          decoration: const InputDecoration(hintText: 'Enter name'),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(),
                            child: Text(
                              'Cancel',
                              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                    color: kPrimary,
                                    fontWeight: FontWeight.w800,
                                  ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(c.text.trim()),
                            child: Text(
                              'Save',
                              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                    color: kPrimary,
                                    fontWeight: FontWeight.w900,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    );
                    if (!mounted) return;
                    if (updated == null || updated.isEmpty) return;
                    setState(() => _deviceName = updated);
                    messenger.showSnackBar(
                      const SnackBar(content: Text('Device name updated (mock).')),
                    );
                  },
                ),
                _InfoTile(
                  title: 'Firmware version',
                  subtitle: _firmware,
                  icon: Icons.memory_rounded,
                ),
                _ActionTile(
                  title: 'Reconnect device',
                  subtitle: 'Attempt to reconnect to HomeSec hardware',
                  icon: Icons.wifi_tethering_rounded,
                  onTap: () {
                    setState(() => _lastSync = 'Just now • reconnect (mock)');
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Reconnecting (mock)...')),
                    );
                  },
                ),
                _InfoTile(
                  title: 'Last sync',
                  subtitle: _lastSync,
                  icon: Icons.sync_rounded,
                ),
              ],
            ),
            const SizedBox(height: 14),
            _Section(
              title: 'App',
              children: [
                _SwitchTile(
                  title: 'Dark mode',
                  subtitle: 'Use dark theme (recommended)',
                  value: _darkMode,
                  onChanged: (v) {
                    setState(() => _darkMode = v);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Theme switching will be wired in Phase 1 polish.'),
                      ),
                    );
                  },
                ),
                _DropdownTile<String>(
                  title: 'Language',
                  subtitle: 'Select app language',
                  icon: Icons.language_rounded,
                  value: _language,
                  items: const ['English', 'Filipino'],
                  onChanged: (v) => setState(() => _language = v),
                ),
                _ActionTile(
                  title: 'Clear cache',
                  subtitle: 'Remove temporary files',
                  icon: Icons.cleaning_services_rounded,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Cache cleared (mock).')),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 14),
            _Section(
              title: 'About',
              children: [
                _InfoTile(
                  title: 'App version',
                  subtitle: '0.1.0 (mock)',
                  icon: Icons.info_outline_rounded,
                ),
                _ActionTile(
                  title: 'Privacy Policy',
                  subtitle: 'View privacy policy',
                  icon: Icons.privacy_tip_rounded,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Privacy Policy (mock).')),
                    );
                  },
                ),
                _ActionTile(
                  title: 'Terms of Service',
                  subtitle: 'View terms',
                  icon: Icons.description_rounded,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Terms of Service (mock).')),
                    );
                  },
                ),
                _ActionTile(
                  title: 'Contact Support',
                  subtitle: 'Get help and support',
                  icon: Icons.support_agent_rounded,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Contact support (mock).')),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

class _RowShell extends StatelessWidget {
  const _RowShell({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final row = GlassCard(
      borderRadius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      backgroundColor: kSurfaceLight.withValues(alpha: 0.55),
      child: Row(
        children: [
          Icon(icon, color: kTextSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: kTextSecondary,
                      ),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );

    if (onTap == null) return Padding(padding: const EdgeInsets.only(top: 10), child: row);
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: row,
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return _RowShell(
      icon: Icons.toggle_on_rounded,
      title: title,
      subtitle: subtitle,
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: kPrimary,
        activeTrackColor: kPrimary.withValues(alpha: 0.28),
        inactiveThumbColor: kTextSecondary,
        inactiveTrackColor: kBorder.withValues(alpha: 0.55),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _RowShell(
      icon: icon,
      title: title,
      subtitle: subtitle,
      trailing: Icon(Icons.chevron_right_rounded, color: kTextSecondary),
      onTap: onTap,
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return _RowShell(
      icon: icon,
      title: title,
      subtitle: subtitle,
    );
  }
}

class _DropdownTile<T> extends StatelessWidget {
  const _DropdownTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final T value;
  final List<T> items;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return _RowShell(
      icon: icon,
      title: title,
      subtitle: subtitle,
      trailing: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          dropdownColor: kSurface,
          iconEnabledColor: kTextSecondary,
          items: items
              .map(
                (e) => DropdownMenuItem<T>(
                  value: e,
                  child: Text(
                    '$e',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: kTextPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v == null) return;
            onChanged(v);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$title set to $v (mock).')),
            );
          },
        ),
      ),
    );
  }
}

class _SliderTile extends StatelessWidget {
  const _SliderTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: GlassCard(
        borderRadius: 16,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        backgroundColor: kSurfaceLight.withValues(alpha: 0.55),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: kTextSecondary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                ),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: kTextSecondary,
                        fontWeight: FontWeight.w900,
                      ),
                ),
              ],
            ),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: kPrimary.withValues(alpha: 0.85),
                inactiveTrackColor: kBorder.withValues(alpha: 0.65),
                thumbColor: kPrimary,
                overlayColor: kPrimary.withValues(alpha: 0.15),
              ),
              child: Slider(
                value: value.clamp(0, 1),
                onChanged: (v) => onChanged(v),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

