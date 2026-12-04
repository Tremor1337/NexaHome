import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'screens/app_shell.dart';

class NexaHomeApp extends StatefulWidget {
  const NexaHomeApp({super.key});

  @override
  State<NexaHomeApp> createState() => _NexaHomeAppState();
}

class _NexaHomeAppState extends State<NexaHomeApp> {
  ThemeMode _themeMode = ThemeMode.system;

  double _textScale = 1.0;

  bool _reduceMotion = false;

  void _changeTheme(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  void _changeTextScale(double scale) {
    setState(() {
      _textScale = scale;
    });
  }

  void _changeReduceMotion(bool value) {
    setState(() {
      _reduceMotion = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NexaHome',

      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      darkTheme: AppTheme.darkTheme,

      themeMode: _themeMode,

      themeAnimationDuration: _reduceMotion
          ? Duration.zero
          : const Duration(milliseconds: 300),

      builder: (BuildContext context, Widget? child) {
        final mediaQuery = MediaQuery.of(context);

        return MediaQuery(
          data: mediaQuery.copyWith(textScaler: TextScaler.linear(_textScale)),
          child: child ?? const SizedBox.shrink(),
        );
      },

      home: AppShell(
        themeMode: _themeMode,
        textScale: _textScale,
        reduceMotion: _reduceMotion,
        onThemeChanged: _changeTheme,
        onTextScaleChanged: _changeTextScale,
        onReduceMotionChanged: _changeReduceMotion,
      ),
    );
  }
}
