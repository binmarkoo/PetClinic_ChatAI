import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'models/app_state.dart';
import 'theme/app_theme.dart';
import 'screens/user/login_screen.dart';
import 'screens/user/user_home_screen.dart';
import 'screens/admin/admin_login_screen.dart';
import 'screens/admin/admin_home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const PetclinicApp(),
    ),
  );
}

class PetclinicApp extends StatelessWidget {
  const PetclinicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Petclinic',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppTheme.primaryMedium,
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),
      home: const AppRouter(),
    );
  }
}

class AppRouter extends StatelessWidget {
  const AppRouter({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    // Check platform
    final platform = Theme.of(context).platform;

    // Desktop platforms (Windows, macOS, Linux) -> Admin App
    final isDesktop = platform == TargetPlatform.windows ||
        platform == TargetPlatform.macOS ||
        platform == TargetPlatform.linux;

    if (isDesktop) {
      // Desktop -> Admin App
      if (!appState.isLoggedIn) {
        return const AdminLoginScreen();
      }
      return const AdminHomeScreen();
    } else {
      // Mobile (Android, iOS) -> User App
      if (!appState.isLoggedIn) {
        return const UserLoginScreen();
      }
      return const UserHomeScreen();
    }
  }
}