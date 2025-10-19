import 'dart:io';
import '../data/hospital_repository.dart';
import '../domain/enums.dart';
import '../domain/doctor.dart';
import '../domain/patient.dart';
import '../domain/appointment.dart';

class HospitalManagementUI {
  final HospitalRepository repository;
  HospitalManagementUI(this.repository);

  void run() {
    print("\n=== Welcome to Hospital Management System ===\n");
    bool running = true;

    while (running) {
      print("\n1. Manage Doctors\n2. Manage Patients\n3. Manage Appointments\n4. View Statistics\n5. Exit");
      var choice = getUserInput('Enter your choice: ');
      switch (choice) {
        case '1':
          manageDoctors();
          break;
        case '2':
          managePatients();
          break;
        case '3':
          manageAppointments();
          break;
        case '4':
          showStatistics();
          break;
        case '5':
          print("\nExiting...");
          running = false;
          break;
        default:
          print('Invalid choice. Please try again.');
      }
    }
  }

  void manageDoctors() {
    while (true) {
      print("\n=== Doctor Management ===");
      print('1. Add Doctor\n2. List All Doctors\n3. Search Doctor\n4. Remove Doctor\n5. Back');
      var choice = getUserInput('Enter your choice: ');

      switch (choice) {
        case '1':
          addDoctor();
          break;
        case '2':
          listDoctors();
          break;
        case '3':
          searchDoctor();
          break;
        case '4':
          removeDoctor();
          break;
        case '5':
          return;
        default:
          print('Invalid choice. Please try again.');
      }
    }
  }

  void addDoctor() {
    final id = getUserInput('Enter Doctor ID: ');
    if (repository.getDoctorById(id) != null) {
      print('Error: Doctor ID already exists.');
      return;
    }

    final name = getUserInput('Enter Name: ');
    final age = int.tryParse(getUserInput('Enter Age: ')) ?? 0;
    final gender = getUserInput('Enter Gender (M/F): ');
    final phone = getUserInput('Enter Phone: ');
    
    print('\nSpecializations:');
    final specs = DoctorSpecialization.values;
    for (var i = 0; i < specs.length; i++) {
      print("${i + 1}. ${specs[i].toString().split('.').last}");
    }
    final specChoice = int.tryParse(getUserInput("Choose specialization (1-${specs.length}): ")) ?? 1;
    final specialization = specs[specChoice - 1];

    final qualifications = getUserInput('Enter Qualifications (comma separated): ').split(',');
    final fee = double.tryParse(getUserInput('Enter Consultation Fee: ')) ?? 0.0;
    final days = getUserInput('Enter Available Days (comma separated, e.g., Monday,Tuesday): ').split(',');

    try {
      repository.addDoctor(Doctor(
        id: id,
        name: name,
        age: age,
        gender: gender,
        phone: phone,
        specialization: specialization,
        qualifications: qualifications,
        consultationFee: fee,
        availableDays: days,
      ));
      print('Doctor added successfully!');
    } catch (e) {
      print("Error: ${e.toString()}");
    }
  }

  void listDoctors() {
    final doctors = repository.getAllDoctors();
    if (doctors.isEmpty) {
      print('No doctors found.');
      return;
    }

    print('\nDoctors List:');
    for (var doctor in doctors) {
      print("\nID: ${doctor.id}");
      print("Name: ${doctor.name}");
      print("Specialization: ${doctor.specialization.toString().split('.').last}");
      print("Available Days: ${doctor.availableDays.join(', ')}");
      print("Consultation Fee: \$${doctor.consultationFee}");
      print('-' * 30);
    }
  }

  void searchDoctor() {
    final id = getUserInput('Enter Doctor ID: ');
    final doctor = repository.getDoctorById(id);
    if (doctor == null) {
      print('Doctor not found.');
      return;
    }

    print('\nDoctor Details:');
    print("ID: ${doctor.id}");
    print("Name: ${doctor.name}");
    print("Age: ${doctor.age}");
    print("Gender: ${doctor.gender}");
    print("Phone: ${doctor.phone}");
    print("Specialization: ${doctor.specialization.toString().split('.').last}");
    print("Qualifications: ${doctor.qualifications.join(', ')}");
    print("Consultation Fee: \$${doctor.consultationFee}");
    print("Available Days: ${doctor.availableDays.join(', ')}");
  }

  void removeDoctor() {
    final id = getUserInput('Enter Doctor ID to remove: ');
    try {
      repository.removeDoctor(id);
      print('Doctor removed successfully!');
    } catch (e) {
      print("Error: ${e.toString()}");
    }
  }

  void managePatients() {
    while (true) {
      print("\n=== Patient Management ===");
      print('1. Add Patient\n2. List All Patients\n3. Search Patient\n4. Remove Patient\n5. Back');
      var choice = getUserInput('Enter your choice: ');

      switch (choice) {
        case '1':
          addPatient();
          break;
        case '2':
          listPatients();
          break;
        case '3':
          searchPatient();
          break;
        case '4':
          removePatient();
          break;
        case '5':
          return;
        default:
          print('Invalid choice. Please try again.');
      }
    }
  }

  void addPatient() {
    final id = getUserInput('Enter Patient ID: ');
    if (repository.getPatientById(id) != null) {
      print('Error: Patient ID already exists.');
      return;
    }

    final name = getUserInput('Enter Name: ');
    final age = int.tryParse(getUserInput('Enter Age: ')) ?? 0;
    final gender = getUserInput('Enter Gender (M/F): ');
    final phone = getUserInput('Enter Phone: ');
    final address = getUserInput('Enter Address: ');
    final bloodGroup = getUserInput('Enter Blood Group: ');
    final history = getUserInput('Enter Medical History (comma separated): ').split(',');

    try {
      repository.addPatient(Patient(
        id: id,
        name: name,
        age: age,
        gender: gender,
        phone: phone,
        address: address,
        bloodGroup: bloodGroup,
        medicalHistory: history,
      ));
      print('Patient added successfully!');
    } catch (e) {
      print("Error: ${e.toString()}");
    }
  }

  void listPatients() {
    final patients = repository.getAllPatients();
    if (patients.isEmpty) {
      print('No patients found.');
      return;
    }

    print('\nPatients List:');
    for (var patient in patients) {
      print("\nID: ${patient.id}");
      print("Name: ${patient.name}");
      print("Age: ${patient.age}");
      print("Blood Group: ${patient.bloodGroup}");
      print('-' * 30);
    }
  }

  void searchPatient() {
    final id = getUserInput('Enter Patient ID: ');
    final patient = repository.getPatientById(id);
    if (patient == null) {
      print('Patient not found.');
      return;
    }

    print('\nPatient Details:');
    print("ID: ${patient.id}");
    print("Name: ${patient.name}");
    print("Age: ${patient.age}");
    print("Gender: ${patient.gender}");
    print("Phone: ${patient.phone}");
    print("Address: ${patient.address}");
    print("Blood Group: ${patient.bloodGroup}");
    print("Medical History: ${patient.medicalHistory.join(', ')}");
  }

  void removePatient() {
    final id = getUserInput('Enter Patient ID to remove: ');
    try {
      repository.removePatient(id);
      print('Patient removed successfully!');
    } catch (e) {
      print("Error: ${e.toString()}");
    }
  }

  void manageAppointments() {
    while (true) {
      print("\n=== Appointment Management ===");
      print('1. Schedule Appointment\n2. List All Appointments\n3. Update Appointment Status\n4. Cancel Appointment\n5. Back');
      var choice = getUserInput('Enter your choice: ');

      switch (choice) {
        case '1':
          scheduleAppointment();
          break;
        case '2':
          listAppointments();
          break;
        case '3':
          updateAppointmentStatus();
          break;
        case '4':
          cancelAppointment();
          break;
        case '5':
          return;
        default:
          print('Invalid choice. Please try again.');
      }
    }
  }

  void scheduleAppointment() {
    final id = getUserInput('Enter Appointment ID: ');
    final patientId = getUserInput('Enter Patient ID: ');
    final doctorId = getUserInput('Enter Doctor ID: ');
    
    final patient = repository.getPatientById(patientId);
    if (patient == null) {
      print('Error: Patient not found.');
      return;
    }

    final doctor = repository.getDoctorById(doctorId);
    if (doctor == null) {
      print('Error: Doctor not found.');
      return;
    }

    print("\nAvailable days for Dr. ${doctor.name}: ${doctor.availableDays.join(', ')}");
    final dateStr = getUserInput('Enter appointment date (YYYY-MM-DD): ');
    final timeStr = getUserInput('Enter appointment time (HH:mm): ');
    
    try {
      final date = DateTime.parse("${dateStr}T${timeStr}:00");
      final reason = getUserInput('Enter reason for appointment: ');

      repository.addAppointment(Appointment(
        id: id,
        patientId: patientId,
        doctorId: doctorId,
        dateTime: date,
        reason: reason,
      ));
      print('Appointment scheduled successfully!');
    } catch (e) {
      print("Error: ${e.toString()}");
    }
  }

  void listAppointments() {
    final appointments = repository.getAllAppointments();
    if (appointments.isEmpty) {
      print('No appointments found.');
      return;
    }

    print('\nAppointments List:');
    for (var appointment in appointments) {
      final doctor = repository.getDoctorById(appointment.doctorId);
      final patient = repository.getPatientById(appointment.patientId);
      
      print("\nID: ${appointment.id}");
      print("Patient: ${patient?.name ?? 'Unknown'}");
      print("Doctor: ${doctor?.name ?? 'Unknown'}");
      print("Date: ${appointment.dateTime.toString().split('.').first}");
      print("Status: ${appointment.status.toString().split('.').last}");
      print("Reason: ${appointment.reason}");
      if (appointment.diagnosis != null) {
        print("Diagnosis: ${appointment.diagnosis}");
      }
      if (appointment.prescription != null) {
        print("Prescription: ${appointment.prescription}");
      }
      print('-' * 30);
    }
  }

  void updateAppointmentStatus() {
    final id = getUserInput('Enter Appointment ID: ');
    final appointment = repository.getAppointmentById(id);
    if (appointment == null) {
      print('Appointment not found.');
      return;
    }

    print("\nCurrent Status: ${appointment.status.toString().split('.').last}");
    print('Available statuses:');
    final statuses = AppointmentStatus.values;
    for (var i = 0; i < statuses.length; i++) {
      print("${i + 1}. ${statuses[i].toString().split('.').last}");
    }

    final statusChoice = int.tryParse(getUserInput("Choose new status (1-${statuses.length}): ")) ?? 1;
    final newStatus = statuses[statusChoice - 1];

    try {
      repository.updateAppointmentStatus(id, newStatus);
      
      if (newStatus == AppointmentStatus.completed) {
        final diagnosis = getUserInput('Enter diagnosis: ');
        final prescription = getUserInput('Enter prescription: ');
        repository.completeAppointment(id, diagnosis, prescription);
      }
      
      print('Appointment status updated successfully!');
    } catch (e) {
      print("Error: ${e.toString()}");
    }
  }

  void cancelAppointment() {
    final id = getUserInput('Enter Appointment ID to cancel: ');
    try {
      repository.updateAppointmentStatus(id, AppointmentStatus.cancelled);
      print('Appointment cancelled successfully!');
    } catch (e) {
      print("Error: ${e.toString()}");
    }
  }

  void showStatistics() {
    final stats = repository.getStatistics();
    print('\n=== Hospital Statistics ===');
    print("Total Doctors: ${stats['totalDoctors']}");
    print("Total Patients: ${stats['totalPatients']}");
    print("Total Appointments: ${stats['totalAppointments']}");
    print("Completed Appointments: ${stats['completedAppointments']}");
    print("Cancelled Appointments: ${stats['cancelledAppointments']}");
    print("Upcoming Appointments: ${stats['upcomingAppointments']}");
  }

  String getUserInput(String prompt) {
    stdout.write(prompt);
    return (stdin.readLineSync() ?? '').trim();
  }
}