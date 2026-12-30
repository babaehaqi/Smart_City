import 'package:flutter/material.dart';

import 'core/state/app_state.dart';
import 'core/theme/app_theme.dart';
import 'features/shell/main_shell_screen.dart';
import 'features/splash/splash_screen.dart';

void main() {
  runApp(const JirSmartCityApp());
}

class JirSmartCityApp extends StatefulWidget {
  const JirSmartCityApp({super.key});

  @override
  State<JirSmartCityApp> createState() => _JirSmartCityAppState();
}

class _JirSmartCityAppState extends State<JirSmartCityApp> {
  final AppAuthState _authState = AppAuthState();
  bool _showSplash = true;

  @override
  void dispose() {
    _authState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JIR Smart City',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: _showSplash
          ? SplashScreen(
              onComplete: () => setState(() => _showSplash = false),
            )
          : MainShellScreen(authState: _authState),
    );
  }
}
