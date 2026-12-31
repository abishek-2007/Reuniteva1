import 'package:flutter/material.dart';

import 'screens/app_shell.dart';
import 'themes/app_theme.dart';

void main() {
  runApp(const ReunitevaApp());
}

class ReunitevaApp extends StatefulWidget {
  const ReunitevaApp({super.key});

  @override
  State<ReunitevaApp> createState() => _ReunitevaAppState();
}

class _ReunitevaAppState extends State<ReunitevaApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reuniteva',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: AppShell(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
