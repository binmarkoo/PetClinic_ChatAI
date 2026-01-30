import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/navigation.dart';
import '../../widgets/common_widgets.dart';
import 'admin_dashboard_screen.dart';
import 'admin_animals_screen.dart';
import 'admin_appointments_screen.dart';
import 'admin_vets_screen.dart';
import 'admin_owners_screen.dart';
import 'admin_protocols_screen.dart';
import 'admin_user_screen.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  int _currentIndex = 0;

  final List<String> _titles = [
    'Petclinic Dashboard',
    'Petclinic Animals',
    'Petclinic Appointments',
    'Petclinic Vets',
    'Petclinic Owners',
    'Petclinic Protocols',
    'User Profile',
  ];

  final List<Widget> _screens = [
    const AdminDashboardScreen(),
    const AdminAnimalsScreen(),
    const AdminAppointmentsScreen(),
    const AdminVetsScreen(),
    const AdminOwnersScreen(),
    const AdminProtocolsScreen(),
    const AdminUserScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: AppTheme.backgroundDecoration,
        child: Row(
          children: [
            // Side navigation
            AdminSideNav(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
            
            // Main content
            Expanded(
              child: Column(
                children: [
                  // Header with search
                  SearchHeader(title: _titles[_currentIndex]),
                  
                  // Content
                  Expanded(
                    child: _screens[_currentIndex],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
