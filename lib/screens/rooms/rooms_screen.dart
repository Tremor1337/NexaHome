import 'package:flutter/material.dart';

import '../../data/dummy_data.dart';
import '../../models/room.dart';
import 'room_details_screen.dart';

class RoomsScreen extends StatelessWidget {
  const RoomsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final int columns = constraints.maxWidth >= 700 ? 2 : 1;

          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rooms',
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),

                const SizedBox(height: 4),

                Text(
                  'Manage your connected devices by room.',
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),

                const SizedBox(height: 24),

                Expanded(
                  child: GridView.builder(
                    itemCount: demoRooms.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisExtent: 145,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                    ),
                    itemBuilder: (context, index) {
                      return _RoomCard(room: demoRooms[index], index: index);
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({required this.room, required this.index});

  final Room room;
  final int index;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final Color background = switch (index) {
      0 => colors.primaryContainer.withValues(alpha: 0.55),
      1 => colors.secondaryContainer.withValues(alpha: 0.55),
      2 => colors.tertiaryContainer.withValues(alpha: 0.55),
      _ => colors.surfaceContainerHigh,
    };

    final IconData roomIcon = switch (room.name) {
      'Living Room' => Icons.weekend_outlined,
      'Bedroom' => Icons.bed_outlined,
      'Kitchen' => Icons.kitchen_outlined,
      _ => Icons.desk_outlined,
    };

    return Semantics(
      button: true,
      label:
          '${room.name}. ${room.deviceCount} devices. ${room.activeCount} active.',
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => RoomDetailsScreen(room: room)),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: colors.surface.withValues(alpha: 0.7),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(roomIcon, color: colors.primary, size: 27),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        room.name,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),

                      const SizedBox(height: 5),

                      Text('${room.deviceCount} devices'),

                      const SizedBox(height: 2),

                      Row(
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: room.activeCount > 0
                                  ? Colors.green
                                  : colors.outline,
                              shape: BoxShape.circle,
                            ),
                          ),

                          const SizedBox(width: 6),

                          Text('${room.activeCount} active'),
                        ],
                      ),
                    ],
                  ),
                ),

                Icon(
                  Icons.chevron_right_rounded,
                  color: colors.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
