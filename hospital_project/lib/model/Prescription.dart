import 'package:hospital_project/model/PrescriptionItem.dart';

class Prescription {

	final int? id;
  final int? prescriptionCode;

//patient details
  final int? patientId;
  final int? patientCode;
  final String? patientName;
  final int? VisitAmmount;
  final int? age;
  final DateTime? dob;
  final String? gender;
  final String? phone;
  final DateTime? lastVisit;

  //doctor details
  final int? doctorId;
  final int? doctorCode;
  final String? doctorName;
  final String? specialize;
  final String? contact;
  final String? availability;
  final String? email;
  final String? roomNumber;
  final String? description;
  final String? image;

  //appointment details
  final int? appointmentId;
  final int? appointmentCode;
  final DateTime? date;
  final String? department;
  final int? status;
  final String? madicleHistry;
  final DateTime? bookingDate;
  final String? paymentStatus;

   final List<PrescriptionItem> items;



  Prescription({
    this.id,
    this.prescriptionCode,

    //patient details
    this.patientId,
    this.patientCode,
    this.patientName,
    this.VisitAmmount,
    this.age,
    this.dob,
    this.gender,
    this.phone,
    this.lastVisit,

    //doctor details
    this.doctorId,
    this.doctorCode,
    this.doctorName,
    this.specialize,
    this.contact,
    this.availability,
    this.email,
    this.roomNumber,
    this.description,
    this.image,

    //appointment details
    this.appointmentId,
    this.appointmentCode,
    this.date,
    this.department,
    this.status,
    this.madicleHistry,
    this.bookingDate,
    this.paymentStatus,


    this.items=const [],



  });


factory Prescription.fromJson(Map<String, dynamic> json) {
  return Prescription(
    id: json['id'],
    prescriptionCode: json['prescriptionCode'],

    // patient details
    patientId: json['patientId'],
    patientCode: json['patientCode'],
    patientName: json['patientName'],
    VisitAmmount: json['VisitAmmount'],
    age: json['age'],
    dob: json['dob'] != null ? DateTime.parse(json['dob']) : null,
    gender: json['gender'],
    phone: json['phone'],
    lastVisit: json['lastVisit'] != null ? DateTime.parse(json['lastVisit']) : null,

    // doctor details
    doctorId: json['doctorId'],
    doctorCode: json['doctorCode'],
    doctorName: json['doctorName'],
    specialize: json['specialize'],
    contact: json['contact'],
    availability: json['availability'],
    email: json['email'],
    roomNumber: json['roomNumber'],
    description: json['description'],
    image: json['image'],

    // appointment details
    appointmentId: json['appointmentId'],
    appointmentCode: json['appointmentCode'],
    date: json['date'] != null ? DateTime.parse(json['date']) : null,
    department: json['department'],
    status: json['status'],
    madicleHistry: json['madicleHistry'],
    bookingDate: json['bookingDate'] != null ? DateTime.parse(json['bookingDate']) : null,
    paymentStatus: json['paymentStatus'],

    // prescription items
    items: (json['items'] as List? ?? [])
        .map((e) => PrescriptionItem.fromJson(e))
        .toList(),
  );
}

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'prescriptionCode': prescriptionCode,

      //patient details
      'patientId': patientId,
      'patientCode': patientCode,
      'patientName': patientName,
      'VisitAmmount': VisitAmmount,
      'age': age,
      'dob': dob?.toIso8601String(),
      'gender': gender,
      'phone': phone,
      'lastVisit': lastVisit?.toIso8601String(),

      //doctor details
      'doctorId': doctorId,
      'doctorCode': doctorCode,
      'doctorName': doctorName,
      'specialize': specialize,
      'contact': contact,
      'availability': availability,
      'email': email,
      'roomNumber': roomNumber,
      'description': description,
      'image': image,

      //appointment details
      'appointmentId': appointmentId,
      'appointmentCode': appointmentCode,
      'date': date?.toIso8601String(),
      'department': department,
      'status': status,
      'madicleHistry': madicleHistry,
      'bookingDate': bookingDate?.toIso8601String(),
      'paymentStatus': paymentStatus,


       "items": items != null
        ? items!.map((e) => e.toJson()).toList()
        : [], // null check
    };
  }
}
