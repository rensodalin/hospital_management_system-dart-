import 'data/hospital_repository.dart';
import 'ui/hospital_management_ui.dart';
import 'domain/doctor.dart';
import 'domain/patient.dart';
import 'domain/appointment.dart';
import 'domain/enums.dart';

void main() {
  final repository = HospitalRepository();

  // Add demo data
  repository.addDoctor(Doctor(
    id: 'D001',
    name: 'Dr. Sarah Johnson',
    age: 45,
    gender: 'F',
    phone: '012345678',
    specialization: DoctorSpecialization.cardiology,
    qualifications: ['MD', 'PhD'],
    consultationFee: 150.0,
    availableDays: ['Monday', 'Wednesday', 'Friday'],
  ));

  repository.addPatient(Patient(
    id: 'P001',
    name: 'John Doe',
    age: 40,
    gender: 'M',
    phone: '0987654321',
    address: 'Phnom Penh',
    bloodGroup: 'A+',
    medicalHistory: ['Hypertension'],
  ));

  repository.addAppointment(Appointment(
    id: 'A001',
    patientId: 'P001',
    doctorId: 'D001',
    dateTime: DateTime.now().add(Duration(days: 1)),
    reason: 'Routine Checkup',
  ));

  final ui = HospitalManagementUI(repository);
  ui.run();
}
