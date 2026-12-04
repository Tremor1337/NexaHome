import 'package:flutter/material.dart';

import '../../models/room.dart';

class RoomDetailsScreen extends StatefulWidget {
  const RoomDetailsScreen({super.key, required this.room});

  final Room room;

  @override
  State<RoomDetailsScreen> createState() => _RoomDetailsScreenState();
}

class _RoomDetailsScreenState extends State<RoomDetailsScreen> {
  late double temperature;

  bool device1 = true;
  bool device2 = false;
  bool device3 = true;

  @override
  void initState() {
    super.initState();

    temperature = widget.room.temperature;

    if (widget.room.name == 'Kitchen') {
      device1 = true;
      device2 = true;
      device3 = false;
    }

    if (widget.room.name == 'Study Room') {
      device1 = true;
      device2 = false;
      device3 = false;
    }
  }

  List<_DeviceInfo> get devices {
    switch (widget.room.name) {
      case 'Living Room':
        return const [
          _DeviceInfo(icon: Icons.lightbulb_outline, name: 'Ceiling Light'),
          _DeviceInfo(icon: Icons.tv_outlined, name: 'Smart TV'),
          _DeviceInfo(icon: Icons.ac_unit, name: 'Air Conditioner'),
        ];

      case 'Bedroom':
        return const [
          _DeviceInfo(icon: Icons.lightbulb_outline, name: 'Bedside Lamp'),
          _DeviceInfo(icon: Icons.blinds_outlined, name: 'Smart Blinds'),
          _DeviceInfo(icon: Icons.ac_unit, name: 'Air Conditioner'),
        ];

      case 'Kitchen':
        return const [
          _DeviceInfo(icon: Icons.lightbulb_outline, name: 'Kitchen Lights'),
          _DeviceInfo(icon: Icons.kitchen_outlined, name: 'Smart Refrigerator'),
          _DeviceInfo(icon: Icons.coffee_outlined, name: 'Coffee Maker'),
        ];

      default:
        return const [
          _DeviceInfo(icon: Icons.lightbulb_outline, name: 'Desk Lamp'),
          _DeviceInfo(icon: Icons.computer_outlined, name: 'Computer'),
          _DeviceInfo(icon: Icons.air_outlined, name: 'Smart Fan'),
        ];
    }
  }

  void updateDevice(int index, bool value) {
    setState(() {
      if (index == 0) {
        device1 = value;
      } else if (index == 1) {
        device2 = value;
      } else {
        device3 = value;
      }
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${devices[index].name} turned ${value ? 'on' : 'off'}'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  bool deviceValue(int index) {
    if (index == 0) {
      return device1;
    }

    if (index == 1) {
      return device2;
    }

    return device3;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(widget.room.name)),

      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: colors.primaryContainer.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: colors.primary,
                  child: Icon(
                    Icons.meeting_room_outlined,
                    color: colors.onPrimary,
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.room.name,
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        '${widget.room.deviceCount} connected devices · ${widget.room.activeCount} active',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),

          Text(
            'Devices',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),

          const SizedBox(height: 12),

          ...List.generate(devices.length, (index) {
            final value = deviceValue(index);

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Semantics(
                label: devices[index].name,
                toggled: value,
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
                        color: value
                            ? colors.primaryContainer
                            : colors.surfaceContainerHighest,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        devices[index].icon,
                        color: value
                            ? colors.onPrimaryContainer
                            : colors.onSurfaceVariant,
                      ),
                    ),
                    title: Text(
                      devices[index].name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(value ? 'Currently on' : 'Currently off'),
                    value: value,
                    onChanged: (newValue) {
                      updateDevice(index, newValue);
                    },
                  ),
                ),
              ),
            );
          }),

          const SizedBox(height: 16),

          Text(
            'Room Climate',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(Icons.thermostat_rounded, color: colors.primary),

                    const SizedBox(width: 8),

                    Text(
                      '${temperature.round()}°C',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),

                    const Spacer(),

                    Text(
                      'Comfort',
                      style: TextStyle(
                        color: colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Semantics(
                  label: 'Room temperature',
                  value: '${temperature.round()} degrees Celsius',
                  child: Slider(
                    min: 18,
                    max: 30,
                    divisions: 12,
                    value: temperature,
                    label: '${temperature.round()}°C',
                    onChanged: (value) {
                      setState(() {
                        temperature = value;
                      });
                    },
                  ),
                ),

                Text(
                  'Adjust the room temperature between 18°C and 30°C.',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DeviceInfo {
  const _DeviceInfo({required this.icon, required this.name});

  final IconData icon;
  final String name;
}
