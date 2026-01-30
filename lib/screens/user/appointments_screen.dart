import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../theme/app_theme.dart';
import '../../models/app_state.dart';
import '../../models/models.dart';

class UserAppointmentsScreen extends StatefulWidget {
  const UserAppointmentsScreen({super.key});

  @override
  State<UserAppointmentsScreen> createState() => _UserAppointmentsScreenState();
}

class _UserAppointmentsScreenState extends State<UserAppointmentsScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  
  final _timeController = TextEditingController();
  final _patientController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _timeController.dispose();
    _patientController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.backgroundDecoration,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 60),
                
                const Text(
                  'Make an Appointment',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                
                // Calendar
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TableCalendar(
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: _focusedDay,
                    selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                      });
                    },
                    calendarStyle: CalendarStyle(
                      selectedDecoration: BoxDecoration(
                        color: AppTheme.buttonRed,
                        shape: BoxShape.circle,
                      ),
                      todayDecoration: BoxDecoration(
                        color: AppTheme.primaryLight,
                        shape: BoxShape.circle,
                      ),
                      defaultTextStyle: const TextStyle(color: Colors.black87),
                      weekendTextStyle: const TextStyle(color: Colors.black54),
                    ),
                    headerStyle: HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                      titleTextStyle: const TextStyle(
                        color: Colors.black87,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      leftChevronIcon: const Icon(Icons.chevron_left, color: Colors.black54),
                      rightChevronIcon: const Icon(Icons.chevron_right, color: Colors.black54),
                    ),
                    calendarFormat: CalendarFormat.month,
                  ),
                ),
                const SizedBox(height: 20),
                
                // Time field
                TextField(
                  controller: _timeController,
                  style: const TextStyle(color: Colors.white),
                  decoration: AppTheme.inputDecoration('Time of Day'),
                ),
                const SizedBox(height: 12),
                
                // Patient field
                TextField(
                  controller: _patientController,
                  style: const TextStyle(color: Colors.white),
                  decoration: AppTheme.inputDecoration('Patient'),
                ),
                const SizedBox(height: 12),
                
                // Description field
                TextField(
                  controller: _descriptionController,
                  style: const TextStyle(color: Colors.white),
                  maxLines: 3,
                  decoration: AppTheme.inputDecoration('Description'),
                ),
                const SizedBox(height: 20),
                
                // Submit button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submitAppointment,
                    style: AppTheme.primaryButtonStyle,
                    child: const Text('Submit'),
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submitAppointment() {
    if (_selectedDay == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a date')),
      );
      return;
    }
    
    final timeParts = _timeController.text.split(':');
    int hour = 9;
    int minute = 0;
    
    if (timeParts.length == 2) {
      hour = int.tryParse(timeParts[0]) ?? 9;
      minute = int.tryParse(timeParts[1]) ?? 0;
    }
    
    final appointment = Appointment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      dateTime: DateTime(
        _selectedDay!.year,
        _selectedDay!.month,
        _selectedDay!.day,
        hour,
        minute,
      ),
      patientName: _patientController.text.isEmpty ? 'Unknown' : _patientController.text,
      description: _descriptionController.text.isEmpty ? 'General checkup' : _descriptionController.text,
    );
    
    context.read<AppState>().addAppointment(appointment);
    
    _timeController.clear();
    _patientController.clear();
    _descriptionController.clear();
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Appointment created successfully!')),
    );
  }
}
