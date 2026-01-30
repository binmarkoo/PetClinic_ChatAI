import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../models/app_state.dart';
import '../../widgets/common_widgets.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats section
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.cardBackground.withOpacity(0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                Text(
                  'Todays view',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    StatCard(
                      title: 'Appointments:',
                      value: appState.appointmentCount.toString(),
                    ),
                    StatCard(
                      title: 'Workload:',
                      value: '${appState.workloadPercent}%',
                    ),
                    StatCard(
                      title: 'New Patients:',
                      value: appState.newPatientsCount.toString(),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          // Current appointments section
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.cardBackground.withOpacity(0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Appointments',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                ...appState.appointments.take(5).map((appointment) {
                  return AppointmentCard(
                    appointment: appointment,
                    color: _getAppointmentColor(appointment.description),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getAppointmentColor(String description) {
    final desc = description.toLowerCase();
    if (desc.contains('vaccine')) {
      return AppTheme.primaryLight;
    } else if (desc.contains('check')) {
      return AppTheme.buttonBlue;
    } else if (desc.contains('castrate')) {
      return AppTheme.buttonGreen;
    }
    return AppTheme.primaryLight;
  }
}
