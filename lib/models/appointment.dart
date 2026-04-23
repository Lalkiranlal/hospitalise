import 'doctor.dart';
import 'prescription.dart';

class PatientDetails {
  final String name;
  final String age;
  final String phone;
  final String? email;
  final String? idFilePath; // Functional: local path to the picked file
  final String? photoPath;  // Functional: local path to the captured photo
  final String? symptoms;

  PatientDetails({
    required this.name,
    required this.age,
    required this.phone,
    this.email,
    this.idFilePath,
    this.photoPath,
    this.symptoms,
  });
}

class Appointment {
  final String id;
  final Doctor doctor;
  final DateTime date;
  final String timeSlot;
  final PatientDetails patientDetails;
  String status; // 'Upcoming', 'Completed', 'Cancelled'
  final String token;
  Prescription? prescription;

  Appointment({
    required this.id,
    required this.doctor,
    required this.date,
    required this.timeSlot,
    required this.patientDetails,
    this.status = 'Upcoming',
    required this.token,
    this.prescription,
  });
}
