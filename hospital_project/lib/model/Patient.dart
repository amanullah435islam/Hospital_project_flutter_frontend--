class Patient {

	final int? id;
  final int? patientCode;
  final String? patientName;
  final int? VisitAmmount;
  final int? age;
  final DateTime? dob;
  final String? gender;
  final String? phone;
  final DateTime? lastVisit;


  Patient({
    this.id,
    this.patientCode,
    this.patientName,
    this.VisitAmmount,
    this.age,
    this.dob,
    this.gender,
    this.phone,
    this.lastVisit,
  });


  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'],
      patientCode: json['patientCode'],
      patientName: json['patientName'],
      VisitAmmount: json['VisitAmmount'],
      //VisitAmmount: json['visit_amount'],
      age: json['age'],
      dob: json['dob'] != null ? DateTime.parse(json['dob']) : null,
      gender: json['gender'],
      phone: json['phone'],
      lastVisit: json['lastVisit'] != null ? DateTime.parse(json['lastVisit']) : null,
     
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientCode': patientCode,
      'patientName': patientName,
      'VisitAmmount': VisitAmmount,
      'age': age,
      'dob': dob?.toIso8601String(),
      'gender': gender,
      'phone': phone,
      'lastVisit': lastVisit?.toIso8601String(),
    };
  }
}