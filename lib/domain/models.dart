enum RoomAvailability { available, occupied }

extension RoomAvailabilityLabel on RoomAvailability {
  String get label => switch (this) {
    RoomAvailability.available => 'Available',
    RoomAvailability.occupied => 'Occupied',
  };
}

class Room {
  const Room({
    required this.number,
    required this.type,
    required this.dailyRate,
    required this.availability,
    this.patientName,
  });

  final String number;
  final String type;
  final int dailyRate;
  final RoomAvailability availability;
  final String? patientName;

  Room copyWith({
    String? number,
    String? type,
    int? dailyRate,
    RoomAvailability? availability,
    String? patientName,
    bool clearPatient = false,
  }) {
    return Room(
      number: number ?? this.number,
      type: type ?? this.type,
      dailyRate: dailyRate ?? this.dailyRate,
      availability: availability ?? this.availability,
      patientName: clearPatient ? null : patientName ?? this.patientName,
    );
  }
}

class Patient {
  const Patient({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.department,
    required this.idType,
    required this.idNumber,
    required this.phone,
    required this.paymentMethod,
    required this.roomNumber,
    required this.admittedAt,
    required this.deposit,
    this.isDischarged = false,
  });

  final String id;
  final String firstName;
  final String lastName;
  final String gender;
  final String department;
  final String idType;
  final String idNumber;
  final String phone;
  final String paymentMethod;
  final String roomNumber;
  final DateTime admittedAt;
  final double deposit;
  final bool isDischarged;

  String get fullName => '$firstName $lastName';

  Patient copyWith({
    String? firstName,
    String? lastName,
    String? gender,
    String? department,
    String? idType,
    String? idNumber,
    String? phone,
    String? paymentMethod,
    String? roomNumber,
    DateTime? admittedAt,
    double? deposit,
    bool? isDischarged,
  }) {
    return Patient(
      id: id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      gender: gender ?? this.gender,
      department: department ?? this.department,
      idType: idType ?? this.idType,
      idNumber: idNumber ?? this.idNumber,
      phone: phone ?? this.phone,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      roomNumber: roomNumber ?? this.roomNumber,
      admittedAt: admittedAt ?? this.admittedAt,
      deposit: deposit ?? this.deposit,
      isDischarged: isDischarged ?? this.isDischarged,
    );
  }
}

class Department {
  const Department({
    required this.name,
    required this.phone,
    required this.area,
  });

  final String name;
  final String phone;
  final String area;
}

class Employee {
  const Employee({
    required this.name,
    required this.role,
    required this.department,
    required this.employeeId,
    required this.phone,
    required this.email,
  });

  final String name;
  final String role;
  final String department;
  final String employeeId;
  final String phone;
  final String email;
}

class Ambulance {
  const Ambulance({
    required this.driverName,
    required this.vehicleNumber,
    required this.location,
    required this.available,
    required this.phone,
  });

  final String driverName;
  final String vehicleNumber;
  final String location;
  final bool available;
  final String phone;
}

class Receipt {
  const Receipt({
    required this.number,
    required this.patient,
    required this.room,
    required this.admittedAt,
    required this.dischargedAt,
    required this.roomCharge,
    required this.registrationCharge,
    required this.deposit,
    required this.paymentMethod,
  });

  final String number;
  final Patient patient;
  final Room room;
  final DateTime admittedAt;
  final DateTime dischargedAt;
  final double roomCharge;
  final double registrationCharge;
  final double deposit;
  final String paymentMethod;

  double get total => roomCharge + registrationCharge;
  double get balance => total - deposit;
}

class ChatMessage {
  const ChatMessage({
    required this.text,
    required this.isPatient,
    required this.sentAt,
  });

  final String text;
  final bool isPatient;
  final DateTime sentAt;
}

class LabReport {
  const LabReport({
    required this.id,
    required this.testName,
    required this.date,
    required this.status,
    required this.result,
  });

  final String id;
  final String testName;
  final DateTime date;
  final String status;
  final String result;
}

class Appointment {
  const Appointment({
    required this.id,
    required this.doctorName,
    required this.date,
    required this.time,
    required this.department,
    this.status = 'Confirmed',
    this.gender = 'Not Specified',
    this.idType = 'N/A',
    this.idNumber = 'N/A',
    this.paymentMethod = 'Unpaid',
    this.totalAmount = 0,
    this.paidAmount = 0,
    this.dueAmount = 0,
    this.returnAmount = 0,
  });

  final String id;
  final String doctorName;
  final DateTime date;
  final String time;
  final String department;
  final String status;
  final String gender;
  final String idType;
  final String idNumber;
  final String paymentMethod;
  final double totalAmount;
  final double paidAmount;
  final double dueAmount;
  final double returnAmount;
}

class PharmacyItem {
  const PharmacyItem({
    required this.name,
    required this.price,
    required this.available,
    required this.type,
  });

  final String name;
  final double price;
  final bool available;
  final String type;
}

class OPDSession {
  const OPDSession({
    required this.doctorName,
    required this.department,
    required this.time,
    required this.days,
    required this.room,
  });

  final String doctorName;
  final String department;
  final String time;
  final String days;
  final String room;
}

class Specialty {
  const Specialty({
    required this.id,
    required this.name,
    required this.icon,
  });

  final String id;
  final String name;
  final dynamic icon;
}

class Doctor {
  const Doctor({
    required this.id,
    required this.name,
    required this.specialtyId,
    required this.role,
    required this.rating,
    required this.experience,
    required this.description,
    this.photoUrl,
  });

  final String id;
  final String name;
  final String specialtyId;
  final String role;
  final double rating;
  final String experience;
  final String description;
  final String? photoUrl;
}

class HealthBlog {
  const HealthBlog({
    required this.id,
    required this.title,
    required this.category,
    required this.readTime,
    required this.imageUrl,
  });

  final String id;
  final String title;
  final String category;
  final String readTime;
  final String imageUrl;
}

class WellnessPackage {
  const WellnessPackage({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.includes,
  });

  final String id;
  final String name;
  final double price;
  final String description;
  final List<String> includes;
}

class Vital {
  const Vital({
    required this.name,
    required this.value,
    required this.unit,
    required this.date,
    required this.icon,
  });

  final String name;
  final String value;
  final String unit;
  final DateTime date;
  final dynamic icon;
}

class UserProfile {
  const UserProfile({
    required this.name,
    required this.phone,
    required this.email,
    required this.bloodGroup,
    required this.loyaltyPoints,
    required this.memberSince,
    this.photoUrl,
  });

  final String name;
  final String phone;
  final String email;
  final String bloodGroup;
  final int loyaltyPoints;
  final DateTime memberSince;
  final String? photoUrl;

  UserProfile copyWith({
    String? name,
    String? phone,
    String? email,
    String? bloodGroup,
    int? loyaltyPoints,
    DateTime? memberSince,
    String? photoUrl,
  }) {
    return UserProfile(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      loyaltyPoints: loyaltyPoints ?? this.loyaltyPoints,
      memberSince: memberSince ?? this.memberSince,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }
}

class Offer {
  const Offer({
    required this.id,
    required this.title,
    required this.description,
    required this.discount,
    required this.code,
  });

  final String id;
  final String title;
  final String description;
  final String discount;
  final String code;
}

class Vaccine {
  const Vaccine({
    required this.id,
    required this.name,
    required this.date,
    required this.status,
    required this.nextDose,
  });

  final String id;
  final String name;
  final DateTime date;
  final String status;
  final String? nextDose;
}

class HealthRecord {
  const HealthRecord({
    required this.id,
    required this.title,
    required this.date,
    required this.type,
    required this.doctor,
  });

  final String id;
  final String title;
  final DateTime date;
  final String type;
  final String doctor;
}
