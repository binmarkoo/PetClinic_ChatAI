// Pet model
class Pet {
  final String id;
  final String name;
  final String species;
  final int age;
  final String ownerName;
  final String? imageUrl;

  Pet({
    required this.id,
    required this.name,
    required this.species,
    required this.age,
    required this.ownerName,
    this.imageUrl,
  });
}

// Appointment model
class Appointment {
  final String id;
  final DateTime dateTime;
  final String patientName;
  final String description;
  final String? vetName;

  Appointment({
    required this.id,
    required this.dateTime,
    required this.patientName,
    required this.description,
    this.vetName,
  });
}

// Vet model
class Vet {
  final String id;
  final String name;
  final String category;

  Vet({
    required this.id,
    required this.name,
    required this.category,
  });
}

// Owner model
class Owner {
  final String id;
  final String name;
  final String address;
  final String city;
  final String telephone;
  final int animalCount;
  final String mainPetType;

  Owner({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.telephone,
    required this.animalCount,
    required this.mainPetType,
  });
}

// Chat message model
class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

// User profile model
class UserProfile {
  String firstName;
  String lastName;
  String address;
  String city;
  String phoneNumber;

  UserProfile({
    this.firstName = '',
    this.lastName = '',
    this.address = '',
    this.city = '',
    this.phoneNumber = '',
  });
}
