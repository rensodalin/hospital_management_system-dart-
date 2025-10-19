import 'person.dart';
import 'enums.dart';

class Doctor extends Person {
  final DoctorSpecialization specialization;
  final List<String> qualifications;
  final double consultationFee;
  final List<String> availableDays;

  Doctor({
    required String id,
    required String name,
    required int age,
    required String gender,
    required String phone,
    required this.specialization,
    required this.qualifications,
    required this.consultationFee,
    required this.availableDays,
  }) : super(id: id, name: name, age: age, gender: gender, phone: phone);

  @override
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'age': age,
        'gender': gender,
        'phone': phone,
        'specialization': specialization.toString(),
        'qualifications': qualifications,
        'consultationFee': consultationFee,
        'availableDays': availableDays,
      };

  @override
  String toString() {
    return '''
Doctor Details:
${super.toString()}
Specialization: ${specialization.toString().split('.').last}
Qualifications: ${qualifications.join(', ')}
Consultation Fee: \$${consultationFee.toStringAsFixed(2)}
Available Days: ${availableDays.join(', ')}
''';
  }
}
