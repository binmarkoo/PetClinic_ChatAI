import 'package:flutter/material.dart';
import 'models.dart';

class AppState extends ChangeNotifier {
  // Current user
  bool _isLoggedIn = false;
  bool _isAdmin = false;
  UserProfile _userProfile = UserProfile();
  
  // User pets
  final List<Pet> _userPets = [
    Pet(id: '1', name: 'Balu', species: 'Hund', age: 5, ownerName: 'Antonio'),
    Pet(id: '2', name: 'Leon', species: 'Hund', age: 3, ownerName: 'Leon'),
    Pet(id: '3', name: 'Whity', species: 'Katze', age: 2, ownerName: 'Maria'),
    Pet(id: '4', name: 'Simba', species: 'Persian cat', age: 113, ownerName: 'Leon'),
  ];
  
  // Admin pets (all pets in system)
  final List<Pet> _allPets = [
    Pet(id: '1', name: 'Balu', species: 'Hund', age: 5, ownerName: 'Antonio'),
    Pet(id: '2', name: 'Balu', species: 'Artkund', age: 5, ownerName: 'Antonio'),
    Pet(id: '3', name: 'Balu', species: 'Hund', age: 5, ownerName: 'Antonio'),
  ];
  
  // Appointments
  final List<Appointment> _appointments = [
    Appointment(
      id: '1',
      dateTime: DateTime(2025, 10, 9, 9, 0),
      patientName: 'Wauwau',
      description: 'Vaccine',
    ),
    Appointment(
      id: '2',
      dateTime: DateTime(2025, 10, 9, 12, 30),
      patientName: 'Luna',
      description: 'Check-Up',
    ),
    Appointment(
      id: '3',
      dateTime: DateTime(2025, 10, 9, 15, 0),
      patientName: 'Marko',
      description: 'Castrate',
    ),
  ];
  
  // Vets
  final List<Vet> _vets = [
    Vet(id: '1', name: 'Dr. Marko Marko', category: 'Anästhesist'),
    Vet(id: '2', name: 'Dr. Whity', category: 'Nurse'),
    Vet(id: '3', name: 'Dr. Winter', category: 'Dentist'),
    Vet(id: '4', name: 'Dr. Lustig', category: 'Dermatologe'),
    Vet(id: '5', name: 'Dr. I ama Surgeon', category: 'Surgeon'),
  ];
  
  // Owners
  final List<Owner> _owners = [
    Owner(
      id: '1',
      name: 'Max Mustermann',
      address: 'HTL-Straße 44',
      city: '5600 St. Johann',
      telephone: '0687 1234567',
      animalCount: 2,
      mainPetType: 'Dog',
    ),
    Owner(
      id: '2',
      name: 'Max Mustermann',
      address: 'HTL-Straße 44',
      city: '5600 St. Johann',
      telephone: '0687 1234567',
      animalCount: 5,
      mainPetType: 'Cat',
    ),
    Owner(
      id: '3',
      name: 'Max Mustermann',
      address: 'HTL-Straße 44',
      city: '5600 St. Johann',
      telephone: '0687 1234567',
      animalCount: 2,
      mainPetType: 'Dog',
    ),
  ];
  
  // Chat messages
  final List<ChatMessage> _chatMessages = [];
  
  // Selected pet for details
  Pet? _selectedPet;
  
  // Getters
  bool get isLoggedIn => _isLoggedIn;
  bool get isAdmin => _isAdmin;
  UserProfile get userProfile => _userProfile;
  List<Pet> get userPets => _userPets;
  List<Pet> get allPets => _allPets;
  List<Appointment> get appointments => _appointments;
  List<Vet> get vets => _vets;
  List<Owner> get owners => _owners;
  List<ChatMessage> get chatMessages => _chatMessages;
  Pet? get selectedPet => _selectedPet;
  
  // Dashboard stats
  int get appointmentCount => _appointments.length;
  int get workloadPercent => 67;
  int get newPatientsCount => 3;
  
  List<Appointment> get todaysAppointments {
    final now = DateTime.now();
    return _appointments.where((a) => 
      a.dateTime.year == now.year &&
      a.dateTime.month == now.month &&
      a.dateTime.day == now.day
    ).toList();
  }
  
  // Actions
  void login({bool asAdmin = false}) {
    _isLoggedIn = true;
    _isAdmin = asAdmin;
    notifyListeners();
  }
  
  void logout() {
    _isLoggedIn = false;
    _isAdmin = false;
    notifyListeners();
  }
  
  void selectPet(Pet pet) {
    _selectedPet = pet;
    notifyListeners();
  }
  
  void updateProfile(UserProfile profile) {
    _userProfile = profile;
    notifyListeners();
  }
  
  void addChatMessage(ChatMessage message) {
    _chatMessages.add(message);
    notifyListeners();
  }
  
  void addAppointment(Appointment appointment) {
    _appointments.add(appointment);
    notifyListeners();
  }
  
  void deleteAppointment(String id) {
    _appointments.removeWhere((a) => a.id == id);
    notifyListeners();
  }
  
  void addVet(Vet vet) {
    _vets.add(vet);
    notifyListeners();
  }
  
  void addOwner(Owner owner) {
    _owners.add(owner);
    notifyListeners();
  }
  
  void updateOwner(Owner owner) {
    final index = _owners.indexWhere((o) => o.id == owner.id);
    if (index != -1) {
      _owners[index] = owner;
      notifyListeners();
    }
  }
  
  void deleteOwner(String id) {
    _owners.removeWhere((o) => o.id == id);
    notifyListeners();
  }
  
  List<Appointment> getAppointmentsForDate(DateTime date) {
    return _appointments.where((a) =>
      a.dateTime.year == date.year &&
      a.dateTime.month == date.month &&
      a.dateTime.day == date.day
    ).toList();
  }
}
