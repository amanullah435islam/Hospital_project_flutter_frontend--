// Add these in your models folder
class Medicine {
  final String medicineCode;
  final String medicineName;
  final String dose;
  final String frequency;
  final String duration;
  
  Medicine({
    required this.medicineCode,
    required this.medicineName,
    required this.dose,
    required this.frequency,
    required this.duration,
  });
}

class MedicalTest {
  final String testCode;
  final String testName;
  final String testType;
  final String description;
  final String unit;
  final String normalRange;
  
  MedicalTest({
    required this.testCode,
    required this.testName,
    required this.testType,
    required this.description,
    required this.unit,
    required this.normalRange,
  });

  //   factory MedicalTest.fromMap(Map<String, dynamic> map) {
  //   return MedicalTest(
  //     testCode: map['testCode'] ?? '',
  //     testName: map['testName'] ?? '',
  //     testType: map['testType'] ?? '',
  //     description: map['description'] ?? '',
  //     unit: map['unit'] ?? '',
  //     normalRange: map['normalRange'] ?? '',
  //   );
  // }
}