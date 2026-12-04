import 'package:flutter/material.dart';

import 'automations/automations_screen.dart';
import 'home/home_screen.dart';
import 'rooms/rooms_screen.dart';
import 'settings/settings_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({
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
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  List<Widget> get _screens => [
    const HomeScreen(),
    const RoomsScreen(),
    const AutomationsScreen(),
    SettingsScreen(
      themeMode: widget.themeMode,
      textScale: widget.textScale,
      reduceMotion: widget.reduceMotion,
      onThemeChanged: widget.onThemeChanged,
      onTextScaleChanged: widget.onTextScaleChanged,
      onReduceMotionChanged: widget.onReduceMotionChanged,
    ),
  ];

  void _changeDestination(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // Mobile / normal phone layout.
        if (constraints.maxWidth < 700) {
          return Scaffold(
            body: IndexedStack(index: _selectedIndex, children: _screens),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _changeDestination,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.meeting_room_outlined),
                  selectedIcon: Icon(Icons.meeting_room),
                  label: 'Rooms',
                ),
                NavigationDestination(
                  icon: Icon(Icons.bolt_outlined),
                  selectedIcon: Icon(Icons.bolt),
                  label: 'Automations',
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings),
                  label: 'Settings',
                ),
              ],
            ),
          );
        }

        // Wide / landscape / tablet layout.
        final bool extendedRail = constraints.maxWidth >= 1000;

        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _changeDestination,
                  extended: extendedRail,
                  minWidth: 76,
                  minExtendedWidth: 210,
                  leading: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: extendedRail
                        ? const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.home_work_rounded, size: 28),
                              SizedBox(width: 12),
                              Text(
                                'NexaHome',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          )
                        : const Icon(Icons.home_work_rounded, size: 30),
                  ),
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: Text('Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.meeting_room_outlined),
                      selectedIcon: Icon(Icons.meeting_room),
                      label: Text('Rooms'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.bolt_outlined),
                      selectedIcon: Icon(Icons.bolt),
                      label: Text('Automations'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.settings_outlined),
                      selectedIcon: Icon(Icons.settings),
                      label: Text('Settings'),
                    ),
                  ],
                ),

                const VerticalDivider(width: 1, thickness: 1),

                // Explicit Flexible demonstrates
                // responsive use of available width.
                Flexible(
                  fit: FlexFit.tight,
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: _screens,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
