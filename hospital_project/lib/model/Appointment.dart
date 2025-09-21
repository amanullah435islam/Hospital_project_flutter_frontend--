class Appointment {

	final int? id;
  final int? appointmentCode;
  final int? patientId;
  final int? patientCode;
  final String? patientName;
  final int? doctorId;
  final int? doctorCode;
  final String? doctorName;
  final DateTime? date;
  final String? department;
  final int? status;
  final String? madicleHistry;
  final DateTime? bookingDate;
  final String? paymentStatus;


   Appointment({
    this.id,
    this.appointmentCode,
    this.patientId,
    this.patientCode,
    this.patientName,
    this.doctorId,
    this.doctorCode,
    this.doctorName,
    this.date,
    this.department,
    this.status,
    this.madicleHistry,
    this.bookingDate,
    this.paymentStatus,

  });

  Appointment copyWith({
    int? status,
  }) {
    return Appointment(
      id: id,
      appointmentCode: appointmentCode,
      patientId: patientId,
      patientCode: patientCode,
      patientName: patientName,
      doctorId: doctorId,
      doctorCode: doctorCode,
      doctorName: doctorName,
      date: date,
      department: department,
      status: status ?? this.status,
      madicleHistry: madicleHistry,
      bookingDate: bookingDate,
      paymentStatus: paymentStatus,

    );
  }


  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'],
      appointmentCode: json['appointmentCode'],
      patientId: json['patientId'],
      patientCode: json['patientCode'],
      patientName: json['patientName'],
      doctorId: json['doctorId'],
      doctorCode: json['doctorCode'],
      doctorName: json['doctorName'],
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      department: json['department'],
      status: json['status'],
      madicleHistry: json['madicleHistry'],
      bookingDate: json['bookingDate'] != null ? DateTime.parse(json['bookingDate']) : null,
      paymentStatus: json['paymentStatus'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'appointmentCode': appointmentCode,
      'patientId': patientId,
      'patientCode': patientCode,
      'patientName': patientName,
      'doctorId': doctorId,
      'doctorCode': doctorCode,
      'doctorName': doctorName,
      'date': date?.toIso8601String(),
      'department': department,
      'status': status,
      'madicleHistry': madicleHistry,
      'bookingDate': bookingDate?.toIso8601String(),
      'paymentStatus': paymentStatus,
    };
  }
}


