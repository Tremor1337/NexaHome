import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double horizontalPadding = constraints.maxWidth >= 600
              ? 32
              : 20;

          return ListView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              20,
              horizontalPadding,
              32,
            ),
            children: [
              // ==================================================
              // HEADER
              // ==================================================
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Good evening',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: colors.onSurfaceVariant),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Welcome to NexaHome',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                  ),
                  Semantics(
                    button: true,
                    label: 'Notifications',
                    child: IconButton.filledTonal(
                      tooltip: 'Notifications',
                      onPressed: () {
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('No new notifications'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      icon: const Icon(Icons.notifications_none_rounded),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // ==================================================
              // HOME STATUS
              // ==================================================
              const _SectionHeader(
                title: 'Home Status',
                actionText: 'Updated now',
              ),

              const SizedBox(height: 12),

              Semantics(
                label: 'Home status. Everything looks good. All connected devices are responding normally.',
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: colors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          color: colors.onPrimary,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Everything looks good',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'All connected devices are responding normally.',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // ==================================================
              // QUICK OVERVIEW
              // ==================================================
              const _SectionHeader(title: 'Quick Overview'),

              const SizedBox(height: 12),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _OverviewCard(
                      icon: Icons.power_settings_new_rounded,
                      value: '8',
                      label: 'Devices on',
                      background: colors.secondaryContainer,
                      foreground: colors.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _OverviewCard(
                      icon: Icons.meeting_room_outlined,
                      value: '4',
                      label: 'Rooms',
                      background: colors.tertiaryContainer,
                      foreground: colors.onTertiaryContainer,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // ==================================================
              // QUICK CONTROLS
              // ==================================================
              const _SectionHeader(title: 'Quick Controls'),

              const SizedBox(height: 12),

              const _QuickControlCard(
                icon: Icons.lightbulb_outline_rounded,
                title: 'Living Room Lights',
                enabledSubtitle: '2 lights connected',
                initialValue: true,
              ),

              const SizedBox(height: 10),

              const _QuickControlCard(
                icon: Icons.ac_unit_rounded,
                title: 'Air Conditioner',
                enabledSubtitle: 'Set to 23°C',
                initialValue: true,
              ),

              const SizedBox(height: 28),

              // ==================================================
              // RECENT ACTIVITY
              // ==================================================
              const _SectionHeader(
                title: 'Recent Activity',
                actionText: 'View all',
              ),

              const SizedBox(height: 12),

              Container(
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: colors.outlineVariant),
                ),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ActivityTile(
                      icon: Icons.lock_outline_rounded,
                      title: 'Front door locked',
                      subtitle: 'Today · 7:32 PM',
                    ),
                    Divider(height: 1),
                    _ActivityTile(
                      icon: Icons.lightbulb_outline_rounded,
                      title: 'Living room light turned on',
                      subtitle: 'Today · 7:21 PM',
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ============================================================
// SECTION HEADER
// ============================================================

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.actionText});

  final String title;
  final String? actionText;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
        if (actionText != null)
          Text(
            actionText!,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}

// ============================================================
// OVERVIEW CARD
//
// Important:
// There is deliberately NO Spacer or vertical Expanded here.
// This prevents the unbounded-height RenderFlex crash.
// ============================================================

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface
                  .withValues(alpha: 0.45),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: foreground, size: 22),
          ),

          const SizedBox(height: 22),

          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontWeight: FontWeight.w800, color: foreground),
          ),

          const SizedBox(height: 2),

          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: foreground),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// QUICK CONTROL
// ============================================================

class _QuickControlCard extends StatefulWidget {
  const _QuickControlCard({
    required this.icon,
    required this.title,
    required this.enabledSubtitle,
    required this.initialValue,
  });

  final IconData icon;
  final String title;
  final String enabledSubtitle;
  final bool initialValue;

  @override
  State<_QuickControlCard> createState() => _QuickControlCardState();
}

class _QuickControlCardState extends State<_QuickControlCard> {
  late bool enabled;

  @override
  void initState() {
    super.initState();
    enabled = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      label: widget.title,
      value: enabled ? 'On' : 'Off',
      toggled: enabled,
      child: Container(
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: SwitchListTile.adaptive(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 5,
          ),
          secondary: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: enabled
                  ? colors.primaryContainer
                  : colors.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: Icon(
              widget.icon,
              color: enabled
                  ? colors.onPrimaryContainer
                  : colors.onSurfaceVariant,
            ),
          ),
          title: Text(
            widget.title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(enabled ? widget.enabledSubtitle : 'Currently off'),
          value: enabled,
          onChanged: (bool value) {
            setState(() {
              enabled = value;
            });

            ScaffoldMessenger.of(context).hideCurrentSnackBar();

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${widget.title} turned ${value ? 'on' : 'off'}'),
                duration: const Duration(seconds: 1),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ============================================================
// ACTIVITY TILE
// ============================================================

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: Icon(icon, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle),
    );
  }
}
