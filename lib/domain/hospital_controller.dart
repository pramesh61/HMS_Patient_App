import 'package:flutter/material.dart';
import 'models.dart';

class HospitalController extends ChangeNotifier {
  bool _isSignedIn = false;
  bool get isSignedIn => _isSignedIn;

  int _activeTabIndex = 0;
  int get activeTabIndex => _activeTabIndex;

  UserProfile _userProfile = UserProfile(
    name: 'Pramesh Lamichhane',
    phone: '9800000000',
    email: 'pramesh@example.test',
    bloodGroup: 'O+ve',
    loyaltyPoints: 1250,
    memberSince: DateTime(2024, 5, 12),
  );
  UserProfile get userProfile => _userProfile;

  final List<Specialty> specialties = [
    const Specialty(id: 'cardio', name: 'Cardiology', icon: Icons.favorite_rounded),
    const Specialty(id: 'nephro', name: 'Nephrology', icon: Icons.water_drop_rounded),
    const Specialty(id: 'ivf', name: 'IVF & Fertility', icon: Icons.child_care_rounded),
    const Specialty(id: 'hepato', name: 'Hepatology', icon: Icons.medication_liquid_rounded),
    const Specialty(id: 'hemato', name: 'Hematology', icon: Icons.bloodtype_rounded),
    const Specialty(id: 'onco', name: 'Oncology', icon: Icons.biotech_rounded),
    const Specialty(id: 'neuro', name: 'Neurology', icon: Icons.psychology_rounded),
    const Specialty(id: 'ortho', name: 'Orthopedics', icon: Icons.accessibility_new_rounded),
    const Specialty(id: 'gynae', name: 'Gynecology', icon: Icons.pregnant_woman_rounded),
    const Specialty(id: 'pedia', name: 'Pediatrics', icon: Icons.child_friendly_rounded),
    const Specialty(id: 'ent', name: 'ENT', icon: Icons.hearing_rounded),
    const Specialty(id: 'derm', name: 'Dermatology', icon: Icons.face_rounded),
    const Specialty(id: 'ophth', name: 'Ophthalmology', icon: Icons.visibility_rounded),
    const Specialty(id: 'uro', name: 'Urology', icon: Icons.water_damage_rounded),
    const Specialty(id: 'gast', name: 'Gastroenterology', icon: Icons.restaurant_rounded),
    const Specialty(id: 'dent', name: 'Dentistry', icon: Icons.settings_brightness_rounded),
    const Specialty(id: 'pulm', name: 'Pulmonology', icon: Icons.air_rounded),
    const Specialty(id: 'endu', name: 'Endocrinology', icon: Icons.bloodtype_outlined),
    const Specialty(id: 'rhue', name: 'Rheumatology', icon: Icons.elderly_rounded),
    const Specialty(id: 'psyc', name: 'Psychiatry', icon: Icons.psychology_alt_rounded),
    const Specialty(id: 'radi', name: 'Radiology', icon: Icons.settings_overscan_rounded),
    const Specialty(id: 'path', name: 'Pathology', icon: Icons.biotech_outlined),
    const Specialty(id: 'phys', name: 'Physiotherapy', icon: Icons.fitness_center_rounded),
  ];

  final List<Doctor> doctors = [
    const Doctor(id: 'd1', name: 'Dr. Ram Thapa', specialtyId: 'cardio', role: 'Senior Cardiologist', rating: 4.9, experience: '15+ Years', description: 'Expert in heart failure management.'),
    const Doctor(id: 'd2', name: 'Dr. Neha Oli', specialtyId: 'onco', role: 'Oncologist', rating: 4.8, experience: '10+ Years', description: 'Specializes in chemotherapy.'),
    const Doctor(id: 'd3', name: 'Dr. Alok Sharma', specialtyId: 'nephro', role: 'Nephrologist', rating: 4.7, experience: '8 Years', description: 'Expert in kidney health.'),
    const Doctor(id: 'd4', name: 'Dr. Anjali Rai', specialtyId: 'hepato', role: 'Hepatologist', rating: 4.9, experience: '12 Years', description: 'Liver disease specialist.'),
    const Doctor(id: 'd5', name: 'Dr. Binod Tamang', specialtyId: 'neuro', role: 'Neurologist', rating: 4.6, experience: '9 Years', description: 'Brain and spine expert.'),
    const Doctor(id: 'd6', name: 'Dr. Sita Yadav', specialtyId: 'ivf', role: 'Fertility Specialist', rating: 4.9, experience: '11 Years', description: 'Reproductive technology expert.'),
    const Doctor(id: 'd7', name: 'Dr. Kiran Karki', specialtyId: 'ortho', role: 'Orthopedic Surgeon', rating: 4.7, experience: '14 Years', description: 'Joint replacement specialist.'),
    const Doctor(id: 'd8', name: 'Dr. Deepa Magar', specialtyId: 'gynae', role: 'Gynecologist', rating: 4.8, experience: '16 Years', description: 'Maternal health expert.'),
    const Doctor(id: 'd9', name: 'Dr. Sunil Rai', specialtyId: 'pedia', role: 'Pediatrician', rating: 4.9, experience: '10 Years', description: 'Child care specialist.'),
    const Doctor(id: 'd10', name: 'Dr. Maya Limbu', specialtyId: 'ent', role: 'ENT Specialist', rating: 4.5, experience: '7 Years', description: 'Ear, nose, and throat expert.'),
    const Doctor(id: 'd11', name: 'Dr. Rajan Shah', specialtyId: 'derm', role: 'Dermatologist', rating: 4.7, experience: '11 Years', description: 'Skin health and aesthetics.'),
    const Doctor(id: 'd12', name: 'Dr. Pujan Pant', specialtyId: 'ophth', role: 'Ophthalmologist', rating: 4.8, experience: '13 Years', description: 'Cataract and laser surgeon.'),
    const Doctor(id: 'd13', name: 'Dr. Saroj Giri', specialtyId: 'uro', role: 'Urologist', rating: 4.6, experience: '8 Years', description: 'Urinary system specialist.'),
    const Doctor(id: 'd14', name: 'Dr. Bina Jha', specialtyId: 'gast', role: 'Gastroenterologist', rating: 4.9, experience: '15 Years', description: 'Digestive system expert.'),
    const Doctor(id: 'd15', name: 'Dr. Roshan Deo', specialtyId: 'dent', role: 'Dentist', rating: 4.7, experience: '6 Years', description: 'Advanced dental care.'),
    const Doctor(id: 'd16', name: 'Dr. Nira KC', specialtyId: 'pulm', role: 'Pulmonologist', rating: 4.8, experience: '12 Years', description: 'Respiratory health expert.'),
    const Doctor(id: 'd17', name: 'Dr. Hemant Pal', specialtyId: 'endu', role: 'Endocrinologist', rating: 4.7, experience: '9 Years', description: 'Hormone and diabetes expert.'),
    const Doctor(id: 'd18', name: 'Dr. Anu Joshi', specialtyId: 'rhue', role: 'Rheumatologist', rating: 4.6, experience: '11 Years', description: 'Arthritis and joint health.'),
    const Doctor(id: 'd19', name: 'Dr. Bimal Das', specialtyId: 'psyc', role: 'Psychiatrist', rating: 4.8, experience: '14 Years', description: 'Mental health specialist.'),
    const Doctor(id: 'd20', name: 'Dr. Reena Sah', specialtyId: 'radi', role: 'Radiologist', rating: 4.9, experience: '10 Years', description: 'Diagnostic imaging expert.'),
    const Doctor(id: 'd21', name: 'Dr. Manoj Pun', specialtyId: 'path', role: 'Pathologist', rating: 4.7, experience: '13 Years', description: 'Lab diagnosis specialist.'),
    const Doctor(id: 'd22', name: 'Dr. Suman Lal', specialtyId: 'phys', role: 'Physiotherapist', rating: 4.8, experience: '7 Years', description: 'Rehabilitation expert.'),
    const Doctor(id: 'd23', name: 'Dr. Gita Aryal', specialtyId: 'hemato', role: 'Hematologist', rating: 4.9, experience: '12 Years', description: 'Blood disorder expert.'),
  ];

  final List<HealthBlog> healthBlogs = [
    const HealthBlog(id: 'b1', title: '10 Tips for a Healthy Heart', category: 'Wellness', readTime: '5 min', imageUrl: 'https://images.unsplash.com/photo-1505751172876-fa1923c5c528?q=80&w=800'),
    const HealthBlog(id: 'b2', title: 'Understanding Diabetes Management', category: 'Health', readTime: '8 min', imageUrl: 'https://images.unsplash.com/photo-1505571574346-a39944d50a86?q=80&w=800'),
    const HealthBlog(id: 'b3', title: 'Mental Health: Breaking the Stigma', category: 'Psychology', readTime: '6 min', imageUrl: 'https://images.unsplash.com/photo-1493839523149-2864fca44919?q=80&w=800'),
    const HealthBlog(id: 'b4', title: 'The Power of Regular Exercise', category: 'Fitness', readTime: '4 min', imageUrl: 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?q=80&w=800'),
    const HealthBlog(id: 'b5', title: 'Balanced Diet for Modern Life', category: 'Nutrition', readTime: '7 min', imageUrl: 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=800'),
  ];

  final List<WellnessPackage> wellnessPackages = [
    const WellnessPackage(id: 'wp1', name: 'Full Body Checkup', price: 4999, description: 'Comprehensive health screening.', includes: ['CBC', 'Lipid Profile', 'LFT', 'KFT', 'ECG']),
    const WellnessPackage(id: 'wp2', name: 'Heart Care Pro', price: 2999, description: 'Focused cardiac screening.', includes: ['ECG', 'ECHO', 'Consultation']),
    const WellnessPackage(id: 'wp3', name: 'Women Health Special', price: 3499, description: 'Essential screenings for women.', includes: ['Bone Density', 'Thyroid Profile', 'Vitamin D']),
  ];

  final List<Vital> vitals = [
    Vital(name: 'Blood Pressure', value: '120/80', unit: 'mmHg', date: DateTime.now(), icon: Icons.speed_rounded),
    Vital(name: 'Heart Rate', value: '72', unit: 'bpm', date: DateTime.now(), icon: Icons.favorite_rounded),
    Vital(name: 'SPO2', value: '98', unit: '%', date: DateTime.now(), icon: Icons.air_rounded),
    Vital(name: 'Weight', value: '70', unit: 'kg', date: DateTime.now(), icon: Icons.monitor_weight_rounded),
  ];

  final List<LabReport> labReports = [
    LabReport(id: 'LR-1001', testName: 'Complete Blood Count (CBC)', date: DateTime.now().subtract(const Duration(days: 5)), status: 'Completed', result: 'Normal'),
    LabReport(id: 'LR-1003', testName: 'Lipid Profile', date: DateTime.now().subtract(const Duration(days: 1)), status: 'Pending', result: 'Processing...'),
  ];

  final List<Appointment> appointments = [
    Appointment(id: 'APP-2001', doctorName: 'Dr. Ram Thapa', date: DateTime.now().add(const Duration(days: 1)), time: '10:30 AM', department: 'Cardiology', gender: 'Male', idType: 'National ID', idNumber: '123-456-789', paymentMethod: 'Fonepay', totalAmount: 3000, paidAmount: 3000),
  ];

  final List<Appointment> previousAppointments = [
    Appointment(id: 'APP-1980', doctorName: 'Dr. Neha Oli', date: DateTime.now().subtract(const Duration(days: 15)), time: '02:00 PM', department: 'Oncology', status: 'Completed', gender: 'Male', idType: 'Passport', idNumber: 'PA123456', paymentMethod: 'Card', totalAmount: 5000, paidAmount: 5000),
  ];

  final List<Ambulance> ambulances = const [
    Ambulance(driverName: 'Ram Rai', vehicleNumber: 'KO 01 CHA 0456', location: 'Biratnagar', available: true, phone: '9810000456'),
    Ambulance(driverName: 'Sita Yadav', vehicleNumber: 'MA 02 CHA 1234', location: 'Janakpur', available: true, phone: '9810011234'),
  ];

  final List<OPDSession> opdSessions = [
    const OPDSession(doctorName: 'Dr. Ram Thapa', department: 'Cardiology', time: '10:00 AM - 01:00 PM', days: 'Mon, Wed, Fri', room: 'OPD-101'),
    const OPDSession(doctorName: 'Dr. Neha Oli', department: 'Oncology', time: '02:00 PM - 05:00 PM', days: 'Sun, Tue, Thu', room: 'OPD-204'),
    const OPDSession(doctorName: 'Dr. Alok Sharma', department: 'Nephrology', time: '09:00 AM - 12:00 PM', days: 'Mon, Tue, Wed', room: 'OPD-105'),
    const OPDSession(doctorName: 'Dr. Deepa Magar', department: 'Gynecology', time: '11:00 AM - 02:00 PM', days: 'Everyday', room: 'OPD-302'),
  ];

  final List<PharmacyItem> pharmacyItems = const [
    PharmacyItem(name: 'Paracetamol 500mg', price: 10, available: true, type: 'Tablet'),
    PharmacyItem(name: 'Amoxicillin 250mg', price: 150, available: true, type: 'Capsule'),
    PharmacyItem(name: 'Cetirizine 10mg', price: 15, available: true, type: 'Tablet'),
    PharmacyItem(name: 'Omeprazole 20mg', price: 25, available: false, type: 'Capsule'),
  ];

  final List<Offer> offers = [
    const Offer(id: 'o1', title: 'Summer Health Check', description: 'Get 20% off on full body checkup packages.', discount: '20% OFF', code: 'SUMMER20'),
    const Offer(id: 'o2', title: 'Dental Special', description: 'Free consultation with any dental treatment.', discount: 'FREE CONSULT', code: 'DENTALFREE'),
  ];

  final List<Vaccine> vaccines = [
    Vaccine(id: 'v1', name: 'COVID-19 Booster', date: DateTime.now().subtract(const Duration(days: 180)), status: 'Completed', nextDose: null),
    Vaccine(id: 'v2', name: 'Influenza (Flu)', date: DateTime.now().subtract(const Duration(days: 30)), status: 'Completed', nextDose: 'July 2027'),
  ];

  final List<HealthRecord> healthRecords = [
    HealthRecord(id: 'hr1', title: 'Annual Physical Examination', date: DateTime.now().subtract(const Duration(days: 365)), type: 'Checkup', doctor: 'Dr. Ram Thapa'),
    HealthRecord(id: 'hr2', title: 'Post-Surgery Follow-up', date: DateTime.now().subtract(const Duration(days: 45)), type: 'Consultation', doctor: 'Dr. Neha Oli'),
  ];

  void signIn() {
    _isSignedIn = true;
    notifyListeners();
  }

  void signOut() {
    _isSignedIn = false;
    _activeTabIndex = 0;
    notifyListeners();
  }

  void setTabIndex(int index) {
    _activeTabIndex = index;
    notifyListeners();
  }

  void updateProfile(UserProfile newProfile) {
    _userProfile = newProfile;
    notifyListeners();
  }

  void bookAppointment({
    required Doctor doctor,
    required DateTime date,
    required String time,
    required String gender,
    required String idType,
    required String idNumber,
    required String paymentMethod,
    required double totalAmount,
    required double paidAmount,
  }) {
    final id = 'APP-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    final dept = specialties.firstWhere((s) => s.id == doctor.specialtyId).name;
    final due = totalAmount > paidAmount ? totalAmount - paidAmount : 0.0;
    final ret = paidAmount > totalAmount ? paidAmount - totalAmount : 0.0;
    
    appointments.insert(0, Appointment(
      id: id,
      doctorName: doctor.name,
      date: date,
      time: time,
      department: dept,
      gender: gender,
      idType: idType,
      idNumber: idNumber,
      paymentMethod: paymentMethod,
      totalAmount: totalAmount,
      paidAmount: paidAmount,
      dueAmount: due,
      returnAmount: ret,
    ));
    notifyListeners();
  }

  void cancelAppointment(String id) {
    appointments.removeWhere((a) => a.id == id);
    notifyListeners();
  }

  void payAppointment(String id) {
    final index = appointments.indexWhere((a) => a.id == id);
    if (index != -1) {
      final old = appointments[index];
      appointments[index] = Appointment(
        id: old.id,
        doctorName: old.doctorName,
        date: old.date,
        time: old.time,
        department: old.department,
        status: 'Paid',
        gender: old.gender,
        idType: old.idType,
        idNumber: old.idNumber,
        paymentMethod: old.paymentMethod,
        totalAmount: old.totalAmount,
        paidAmount: old.totalAmount,
        dueAmount: 0,
        returnAmount: old.returnAmount,
      );
      notifyListeners();
    }
  }

  String assistantReply(String message) {
    final query = message.toLowerCase();
    if (query.contains('room') || query.contains('bed')) {
      return 'Bishnu Tara has premium emergency and general beds. You can check availability by visiting the Emergency tab or contacting reception at 061-460232.';
    }
    if (query.contains('doctor') || query.contains('department') || query.contains('specialty')) {
      return 'We have 23 departments including Cardiology, Oncology, and IVF. You can see the full list and all doctor profiles in the Specialty section on the Home dashboard.';
    }
    if (query.contains('appointment') || query.contains('book')) {
      return 'Booking is easy! Go to the Appointment tab, select your specialty and doctor, then fill out the registration form to get your digital ticket.';
    }
    if (query.contains('vital') || query.contains('pressure') || query.contains('heart rate')) {
      return 'Your latest vitals (BP, Heart Rate, SPO2) are tracked in the Home dashboard under Quick Actions -> Vitals.';
    }
    if (query.contains('report') || query.contains('lab') || query.contains('test')) {
      return 'You can view your pathology and lab reports directly in Home -> Quick Actions -> Reports. Pending tests will update automatically once completed.';
    }
    if (query.contains('pharmacy') || query.contains('medicine') || query.contains('cough')) {
      return 'Our in-house pharmacy is open 24/7. Check medicine availability and pricing in Home -> Quick Actions -> Medicines.';
    }
    if (query.contains('emergency') || query.contains('ambulance') || query.contains('sos')) {
      return 'FOR EMERGENCIES: Use the Emergency tab to trigger an SOS alert or call our 24/7 ambulance service at 9810000456.';
    }
    if (query.contains('wellness') || query.contains('package') || query.contains('checkup')) {
      return 'We offer several wellness packages like "Full Body Checkup" and "Heart Care Pro". Browse them in the Wellness tab.';
    }
    if (query.contains('points') || query.contains('loyalty') || query.contains('reward')) {
      return 'You currently have ${_userProfile.loyaltyPoints} points. You can check your active rewards and membership status in the More tab.';
    }
    if (query.contains('profile') || query.contains('edit') || query.contains('change name')) {
      return 'To update your details, go to the More tab and tap on your profile header to access the Edit Profile page.';
    }
    return 'I am your personal health assistant for Bishnu Tara Memorial Hospital. I can help with appointments, lab reports, vitals, wellness plans, and emergency info. What would you like to know?';
  }
}
