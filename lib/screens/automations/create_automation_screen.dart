import 'package:flutter/material.dart';

import '../../models/automation_rule.dart';

class CreateAutomationScreen extends StatefulWidget {
  const CreateAutomationScreen({super.key});

  @override
  State<CreateAutomationScreen> createState() => _CreateAutomationScreenState();
}

class _CreateAutomationScreenState extends State<CreateAutomationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();

  String? selectedRoom;
  String? selectedDevice;
  String? selectedAction;

  TimeOfDay selectedTime = const TimeOfDay(hour: 20, minute: 0);

  bool enabled = true;

  final List<String> rooms = [
    'Living Room',
    'Bedroom',
    'Kitchen',
    'Study Room',
  ];

  final List<String> devices = [
    'Ceiling Light',
    'Bedside Lamp',
    'Smart TV',
    'Air Conditioner',
    'Smart Blinds',
    'Coffee Maker',
    'Smart Fan',
  ];

  final List<String> actions = ['Turn On', 'Turn Off'];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _selectTime() async {
    final TimeOfDay? result = await showTimePicker(
      context: context,
      initialTime: selectedTime,
      helpText: 'Select automation time',
    );

    if (result == null) {
      return;
    }

    setState(() {
      selectedTime = result;
    });
  }

  void _saveAutomation() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (selectedRoom == null ||
        selectedDevice == null ||
        selectedAction == null) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all automation options.'),
        ),
      );

      return;
    }

    final rule = AutomationRule(
      name: _nameController.text.trim(),
      room: selectedRoom!,
      device: selectedDevice!,
      action: selectedAction!,
      time: selectedTime.format(context),
      enabled: enabled,
    );

    Navigator.of(context).pop(rule);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Create Automation')),

      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            Container(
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
                      Icons.auto_awesome_rounded,
                      color: colors.onPrimary,
                    ),
                  ),

                  const SizedBox(width: 15),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Build a smart routine',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Choose when and how NexaHome should control a device.',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            Text(
              'Routine Details',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),

            const SizedBox(height: 14),

            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Automation name',
                hintText: 'e.g. Movie Night',
                prefixIcon: Icon(Icons.edit_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter an automation name.';
                }

                if (value.trim().length < 3) {
                  return 'Name must contain at least 3 characters.';
                }

                return null;
              },
            ),

            const SizedBox(height: 14),

            DropdownButtonFormField<String>(
              initialValue: selectedRoom,
              decoration: const InputDecoration(
                labelText: 'Room',
                prefixIcon: Icon(Icons.meeting_room_outlined),
              ),
              items: rooms
                  .map(
                    (room) => DropdownMenuItem(value: room, child: Text(room)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedRoom = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select a room.';
                }

                return null;
              },
            ),

            const SizedBox(height: 14),

            DropdownButtonFormField<String>(
              initialValue: selectedDevice,
              decoration: const InputDecoration(
                labelText: 'Device',
                prefixIcon: Icon(Icons.devices_outlined),
              ),
              items: devices
                  .map(
                    (device) =>
                        DropdownMenuItem(value: device, child: Text(device)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedDevice = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select a device.';
                }

                return null;
              },
            ),

            const SizedBox(height: 14),

            DropdownButtonFormField<String>(
              initialValue: selectedAction,
              decoration: const InputDecoration(
                labelText: 'Action',
                prefixIcon: Icon(Icons.bolt_outlined),
              ),
              items: actions
                  .map(
                    (action) =>
                        DropdownMenuItem(value: action, child: Text(action)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedAction = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select an action.';
                }

                return null;
              },
            ),

            const SizedBox(height: 22),

            Text(
              'Schedule',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),

            const SizedBox(height: 12),

            Semantics(
              button: true,
              label: 'Automation time. ${selectedTime.format(context)}.',
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: colors.outlineVariant),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  onTap: _selectTime,
                  leading: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.schedule_outlined,
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                  title: const Text('Time'),
                  subtitle: Text(selectedTime.format(context)),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                border: Border.all(color: colors.outlineVariant),
                borderRadius: BorderRadius.circular(18),
              ),
              child: SwitchListTile.adaptive(
                title: const Text('Enable immediately'),
                subtitle: const Text(
                  'The routine will become active after it is saved.',
                ),
                value: enabled,
                onChanged: (value) {
                  setState(() {
                    enabled = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 28),

            FilledButton.icon(
              onPressed: _saveAutomation,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Save Automation'),
            ),

            const SizedBox(height: 12),

            Text(
              'Prototype note: This automation is stored only for the current app session.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
