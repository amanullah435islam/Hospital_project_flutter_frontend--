class Doctor {

	final int? id;
  final int? doctorCode;
  final String? doctorName;
  final String? specialize;
  final String? contact;
  final String? availability;
  final String? email;
  final String? roomNumber;
  final String? description;
  final String? image;

	
  Doctor({
    this.id,
    this.doctorCode,
    this.doctorName,
    this.specialize,
    this.contact,
    this.availability,
    this.email,
    this.roomNumber,
    this.description,
    this.image,
  });


factory Doctor.fromJson(Map<String, dynamic> json) {
  const baseUrl = "http://localhost:8080/image/";
  return Doctor(
    id: json['id'],
    doctorCode: json['doctorCode'],
    doctorName: json['doctorName'],
    specialize: json['specialize'],
    contact: json['contact'],
    availability: json['availability'],
    email: json['email'],
    roomNumber: json['roomNumber'],
    description: json['description'],
    image: json['image'] != null ? baseUrl + json['image'] : null,
  );
}


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'doctorCode': doctorCode,
      'doctorName': doctorName,
      'specialize': specialize,
      'contact': contact,
      'availability': availability,
      'email': email,
      'roomNumber': roomNumber,
      'description': description,
      'image': image,
     // 'lastVisit': lastVisit?.toIso8601String(),
    };
  }
}