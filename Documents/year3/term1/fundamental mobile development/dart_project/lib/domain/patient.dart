import 'person.dart';
import 'enums.dart';

class Patient extends Person {
  final String address;
  final String bloodGroup;
  final List<String> medicalHistory;
  final PatientStatus status;
  final DateTime registrationDate;

  Patient({
    required String id,
    required String name,
    required int age,
    required String gender,
    required String phone,
    required this.address,
    required this.bloodGroup,
    required this.medicalHistory,
    this.status = PatientStatus.active,
    DateTime? registrationDate,
  })  : registrationDate = registrationDate ?? DateTime.now(),
        super(id: id, name: name, age: age, gender: gender, phone: phone);

  @override
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'age': age,
        'gender': gender,
        'phone': phone,
        'address': address,
        'bloodGroup': bloodGroup,
        'medicalHistory': medicalHistory,
        'status': status.toString(),
        'registrationDate': registrationDate.toIso8601String(),
      };

  @override
  String toString() {
    return '''
Patient Details:
${super.toString()}
Address: $address
Blood Group: $bloodGroup
Status: ${status.toString().split('.').last}
Medical History: ${medicalHistory.isEmpty ? 'None' : medicalHistory.join(', ')}
Registration Date: ${registrationDate.toLocal().toString().split(' ')[0]}
''';
  }
}
