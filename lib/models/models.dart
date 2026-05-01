// User Model
class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profileImage;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.profileImage = '',
  });
}

// Vehicle Model
class Vehicle {
  final String id;
  final String name;
  final String model;
  final String registrationNumber;
  final String manufacturingDate;
  final String mileage;
  final String image;
  final bool isActive;

  Vehicle({
    required this.id,
    required this.name,
    required this.model,
    required this.registrationNumber,
    required this.manufacturingDate,
    required this.mileage,
    this.image = '',
    this.isActive = true,
  });

  Vehicle copyWith({
    String? id,
    String? name,
    String? model,
    String? registrationNumber,
    String? manufacturingDate,
    String? mileage,
    String? image,
    bool? isActive,
  }) {
    return Vehicle(
      id: id ?? this.id,
      name: name ?? this.name,
      model: model ?? this.model,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      manufacturingDate: manufacturingDate ?? this.manufacturingDate,
      mileage: mileage ?? this.mileage,
      image: image ?? this.image,
      isActive: isActive ?? this.isActive,
    );
  }
}

// Service Model
class Service {
  final String id;
  final String vehicleId;
  final String serviceName;
  final String date;
  final String mileage;
  final String cost;
  final String notes;
  final String status;

  Service({
    required this.id,
    required this.vehicleId,
    required this.serviceName,
    required this.date,
    required this.mileage,
    required this.cost,
    required this.notes,
    this.status = 'Completed',
  });

  Service copyWith({
    String? id,
    String? vehicleId,
    String? serviceName,
    String? date,
    String? mileage,
    String? cost,
    String? notes,
    String? status,
  }) {
    return Service(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      serviceName: serviceName ?? this.serviceName,
      date: date ?? this.date,
      mileage: mileage ?? this.mileage,
      cost: cost ?? this.cost,
      notes: notes ?? this.notes,
      status: status ?? this.status,
    );
  }
}

// Reminder Model
class Reminder {
  final String id;
  final String vehicleId;
  final String title;
  final String dueDate;
  final String priority;
  final bool isCompleted;

  Reminder({
    required this.id,
    required this.vehicleId,
    required this.title,
    required this.dueDate,
    this.priority = 'Medium',
    this.isCompleted = false,
  });

  Reminder copyWith({
    String? id,
    String? vehicleId,
    String? title,
    String? dueDate,
    String? priority,
    bool? isCompleted,
  }) {
    return Reminder(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      title: title ?? this.title,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

// Document Model
class Document {
  final String id;
  final String vehicleId;
  final String title;
  final String expiryDate;
  final String filePath;

  Document({
    required this.id,
    required this.vehicleId,
    required this.title,
    required this.expiryDate,
    this.filePath = '',
  });

  Document copyWith({
    String? id,
    String? vehicleId,
    String? title,
    String? expiryDate,
    String? filePath,
  }) {
    return Document(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      title: title ?? this.title,
      expiryDate: expiryDate ?? this.expiryDate,
      filePath: filePath ?? this.filePath,
    );
  }
}
