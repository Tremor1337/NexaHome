import 'package:flutter/material.dart';

import '../../models/automation_rule.dart';
import 'create_automation_screen.dart';

class AutomationsScreen extends StatefulWidget {
  const AutomationsScreen({super.key});

  @override
  State<AutomationsScreen> createState() => _AutomationsScreenState();
}

class _AutomationsScreenState extends State<AutomationsScreen> {
  final List<AutomationRule> _automations = [
    const AutomationRule(
      name: 'Good Morning',
      room: 'Bedroom',
      device: 'Bedside Lamp',
      action: 'Turn On',
      time: '7:00 AM',
      enabled: true,
    ),
    const AutomationRule(
      name: 'Leaving Home',
      room: 'Whole Home',
      device: 'Connected Devices',
      action: 'Turn Off',
      time: '8:30 AM',
      enabled: true,
    ),
    const AutomationRule(
      name: 'Movie Night',
      room: 'Living Room',
      device: 'Smart TV',
      action: 'Turn On',
      time: '8:00 PM',
      enabled: false,
    ),
  ];

  int get activeCount => _automations.where((item) => item.enabled).length;

  Future<void> _addAutomation() async {
    final AutomationRule? result = await Navigator.of(context)
        .push<AutomationRule>(
          MaterialPageRoute(builder: (_) => const CreateAutomationScreen()),
        );

    if (result == null) {
      return;
    }

    setState(() {
      _automations.add(result);
    });

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${result.name} automation created')),
    );
  }

  void _toggleAutomation(int index, bool value) {
    final current = _automations[index];

    setState(() {
      _automations[index] = current.copyWith(enabled: value);
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${current.name} ${value ? 'enabled' : 'disabled'}'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _deleteAutomation(int index) {
    final removed = _automations[index];

    setState(() {
      _automations.removeAt(index);
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${removed.name} removed'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _automations.insert(index, removed);
            });
          },
        ),
      ),
    );
  }

  IconData _automationIcon(AutomationRule automation) {
    if (automation.name.toLowerCase().contains('morning')) {
      return Icons.wb_sunny_outlined;
    }

    if (automation.name.toLowerCase().contains('movie')) {
      return Icons.movie_outlined;
    }

    if (automation.name.toLowerCase().contains('leaving')) {
      return Icons.directions_walk_outlined;
    }

    return Icons.auto_awesome_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
          children: [
            Text(
              'Automations',
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),

            const SizedBox(height: 4),

            Text(
              'Create routines that control your home automatically.',
              style: Theme.of(context).textTheme.bodyLarge
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),

            const SizedBox(height: 24),

            // --------------------------------------------
            // SUMMARY CARD
            // --------------------------------------------
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.auto_awesome_rounded,
                      color: colors.onPrimary,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$activeCount active routines',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 3),

                        Text('${_automations.length} automations configured'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            Text(
              'Smart Routines',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),

            const SizedBox(height: 12),

            if (_automations.isEmpty)
              _EmptyAutomationState(onCreate: _addAutomation)
            else
              ...List.generate(_automations.length, (index) {
                final automation = _automations[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Semantics(
                    label:
                        '${automation.name}. ${automation.time}. ${automation.device}.',
                    toggled: automation.enabled,
                    child: Container(
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: colors.outlineVariant),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            contentPadding: const EdgeInsets.fromLTRB(
                              16,
                              12,
                              8,
                              4,
                            ),

                            leading: Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: automation.enabled
                                    ? colors.primaryContainer
                                    : colors.surfaceContainerHighest,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _automationIcon(automation),
                                color: automation.enabled
                                    ? colors.onPrimaryContainer
                                    : colors.onSurfaceVariant,
                              ),
                            ),

                            title: Text(
                              automation.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                '${automation.time} · ${automation.room}',
                              ),
                            ),

                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Switch.adaptive(
                                  value: automation.enabled,
                                  onChanged: (value) {
                                    _toggleAutomation(index, value);
                                  },
                                ),

                                PopupMenuButton<String>(
                                  tooltip: 'Automation options',
                                  onSelected: (value) {
                                    if (value == 'delete') {
                                      _deleteAutomation(index);
                                    }
                                  },
                                  itemBuilder: (context) => const [
                                    PopupMenuItem(
                                      value: 'delete',
                                      child: Row(
                                        children: [
                                          Icon(Icons.delete_outline),
                                          SizedBox(width: 10),
                                          Text('Delete'),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const Divider(height: 1),

                          Padding(
                            padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.devices_outlined,
                                  size: 18,
                                  color: colors.onSurfaceVariant,
                                ),

                                const SizedBox(width: 7),

                                Expanded(
                                  child: Text(
                                    '${automation.device} · ${automation.action}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                  ),
                                ),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: automation.enabled
                                        ? colors.primaryContainer
                                        : colors.surfaceContainerHighest,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    automation.enabled ? 'Active' : 'Paused',
                                    style: TextStyle(
                                      color: automation.enabled
                                          ? colors.onPrimaryContainer
                                          : colors.onSurfaceVariant,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addAutomation,
        icon: const Icon(Icons.add),
        label: const Text('Add Automation'),
      ),
    );
  }
}

class _EmptyAutomationState extends StatelessWidget {
  const _EmptyAutomationState({required this.onCreate});

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          const Icon(Icons.auto_awesome_outlined, size: 44),

          const SizedBox(height: 12),

          const Text(
            'No automations yet',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),

          const SizedBox(height: 6),

          const Text(
            'Create a routine to automate your smart home.',
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 18),

          FilledButton.icon(
            onPressed: onCreate,
            icon: const Icon(Icons.add),
            label: const Text('Create Automation'),
          ),
        ],
      ),
    );
  }
}
