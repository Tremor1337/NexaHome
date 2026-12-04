import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.textScale,
    required this.reduceMotion,
    required this.onThemeChanged,
    required this.onTextScaleChanged,
    required this.onReduceMotionChanged,
  });

  final ThemeMode themeMode;
  final double textScale;
  final bool reduceMotion;

  final ValueChanged<ThemeMode> onThemeChanged;

  final ValueChanged<double> onTextScaleChanged;

  final ValueChanged<bool> onReduceMotionChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool deviceAlerts = true;
  bool securityAlerts = true;

  bool get largerText => widget.textScale > 1.0;

  Future<void> _showAdaptiveDialog({
    required String title,
    required String message,
  }) async {
    if (Platform.isIOS) {
      await showCupertinoDialog<void>(
        context: context,
        builder: (BuildContext context) {
          return CupertinoAlertDialog(
            title: Text(title),
            content: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(message),
            ),
            actions: [
              CupertinoDialogAction(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('OK'),
              ),
            ],
          );
        },
      );

      return;
    }

    await showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  String _themeLabel(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'Light';

      case ThemeMode.dark:
        return 'Dark';

      case ThemeMode.system:
        return 'System';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          Text(
            'Settings',
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),

          const SizedBox(height: 4),

          Text(
            'Personalise NexaHome and manage accessibility.',
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(color: colors.onSurfaceVariant),
          ),

          const SizedBox(height: 26),

          // ==================================================
          // APPEARANCE
          // ==================================================
          const _SettingsSectionTitle(title: 'Appearance'),

          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: _settingsDecoration(colors),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _SettingsIcon(icon: Icons.palette_outlined),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'App Theme',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),

                          const SizedBox(height: 2),

                          Text(
                            'Currently ${_themeLabel(widget.themeMode)}',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment<ThemeMode>(
                        value: ThemeMode.system,
                        label: Text('System'),
                        icon: Icon(Icons.settings_suggest_outlined),
                      ),

                      ButtonSegment<ThemeMode>(
                        value: ThemeMode.light,
                        label: Text('Light'),
                        icon: Icon(Icons.light_mode_outlined),
                      ),

                      ButtonSegment<ThemeMode>(
                        value: ThemeMode.dark,
                        label: Text('Dark'),
                        icon: Icon(Icons.dark_mode_outlined),
                      ),
                    ],

                    selected: {widget.themeMode},

                    onSelectionChanged: (selection) {
                      widget.onThemeChanged(selection.first);
                    },

                    showSelectedIcon: false,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // ==================================================
          // ACCESSIBILITY
          // ==================================================
          const _SettingsSectionTitle(title: 'Accessibility'),

          const SizedBox(height: 10),

          Container(
            decoration: _settingsDecoration(colors),
            child: Column(
              children: [
                SwitchListTile.adaptive(
                  secondary: const _SettingsIcon(
                    icon: Icons.text_fields_outlined,
                  ),

                  title: const Text('Larger Text'),

                  subtitle: const Text(
                    'Increase text size throughout the app.',
                  ),

                  value: largerText,

                  onChanged: (bool value) {
                    widget.onTextScaleChanged(value ? 1.15 : 1.0);
                  },
                ),

                const Divider(height: 1),

                SwitchListTile.adaptive(
                  secondary: const _SettingsIcon(
                    icon: Icons.animation_outlined,
                  ),

                  title: const Text('Reduce Motion'),

                  subtitle: const Text(
                    'Reduce interface animation where possible.',
                  ),

                  value: widget.reduceMotion,

                  onChanged: widget.onReduceMotionChanged,
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // ==================================================
          // NOTIFICATIONS
          // ==================================================
          const _SettingsSectionTitle(title: 'Notifications'),

          const SizedBox(height: 10),

          Container(
            decoration: _settingsDecoration(colors),
            child: Column(
              children: [
                SwitchListTile.adaptive(
                  secondary: const _SettingsIcon(icon: Icons.devices_outlined),

                  title: const Text('Device Alerts'),

                  subtitle: const Text(
                    'Receive important smart-device updates.',
                  ),

                  value: deviceAlerts,

                  onChanged: (bool value) {
                    setState(() {
                      deviceAlerts = value;
                    });
                  },
                ),

                const Divider(height: 1),

                SwitchListTile.adaptive(
                  secondary: const _SettingsIcon(icon: Icons.shield_outlined),

                  title: const Text('Security Alerts'),

                  subtitle: const Text('Receive home security notifications.'),

                  value: securityAlerts,

                  onChanged: (bool value) {
                    setState(() {
                      securityAlerts = value;
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // ==================================================
          // HOME
          // ==================================================
          const _SettingsSectionTitle(title: 'Home'),

          const SizedBox(height: 10),

          Container(
            decoration: _settingsDecoration(colors),
            child: const Column(
              children: [
                ListTile(
                  leading: _SettingsIcon(icon: Icons.home_outlined),
                  title: Text('Home Name'),
                  subtitle: Text('My Home'),
                  trailing: Icon(Icons.chevron_right),
                ),

                Divider(height: 1),

                ListTile(
                  leading: _SettingsIcon(icon: Icons.devices_other_outlined),
                  title: Text('Connected Devices'),
                  subtitle: Text('12 demo devices'),
                  trailing: Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // ==================================================
          // PRIVACY & ABOUT
          // ==================================================
          const _SettingsSectionTitle(title: 'Privacy & Information'),

          const SizedBox(height: 10),

          Container(
            decoration: _settingsDecoration(colors),
            child: Column(
              children: [
                Semantics(
                  button: true,
                  label: 'Privacy and Data information',
                  child: ListTile(
                    leading: const _SettingsIcon(
                      icon: Icons.privacy_tip_outlined,
                    ),
                    title: const Text('Privacy & Data'),
                    subtitle: const Text(
                      'Learn how prototype data is handled.',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _showAdaptiveDialog(
                        title: 'Privacy & Data',
                        message:
                            'NexaHome uses fictional demonstration data only. '
                            'No real personal, location, authentication, or household data is collected or stored. '
                            'A production version would use encrypted storage, HTTPS communication, secure authentication, '
                            'role-based permissions and explicit user consent.',
                      );
                    },
                  ),
                ),

                const Divider(height: 1),

                Semantics(
                  button: true,
                  label: 'About NexaHome',
                  child: ListTile(
                    leading: const _SettingsIcon(icon: Icons.info_outline),
                    title: const Text('About NexaHome'),
                    subtitle: const Text('Version 1.0 · UI/UX prototype'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _showAdaptiveDialog(
                        title: 'NexaHome',
                        message:
                            'NexaHome is a cross-platform smart-home UI/UX prototype designed in Flutter. '
                            'The prototype demonstrates responsive design, accessible controls, platform-aware behaviour '
                            'and realistic smart-device interactions without backend services.',
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          Center(
            child: Text(
              Platform.isIOS
                  ? 'Optimised for iOS interface behaviour'
                  : 'Optimised for Android Material behaviour',
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}

BoxDecoration _settingsDecoration(ColorScheme colors) {
  return BoxDecoration(
    color: colors.surfaceContainerLow,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: colors.outlineVariant),
  );
}

class _SettingsSectionTitle extends StatelessWidget {
  const _SettingsSectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge
          ?.copyWith(fontWeight: FontWeight.w800),
    );
  }
}

class _SettingsIcon extends StatelessWidget {
  const _SettingsIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: colors.onPrimaryContainer, size: 21),
    );
  }
}
