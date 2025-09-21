import 'dart:convert';

import 'package:hospital_project/model/Prescription.dart';
import 'package:http/http.dart' as http;

class PrescriptionService {
  final String base = "http://localhost:8080/api/prescription/save";
  final String base1 = "http://localhost:8080/api/prescription"; // Emulator fix

  Future<List<Prescription>> listByPatient(int patientId) async {
    final res = await http.get(Uri.parse("$base1/by-patient?patientId=$patientId"));
    if(res.statusCode==200){
      final List data = json.decode(res.body);
      return data.map((e)=>Prescription.fromJson(e)).toList();
    }
    throw Exception("Failed to load prescriptions");
  }



  Future<Prescription> create(Prescription p) async {
    final res = await http.post(Uri.parse("$base/prescriptions"),
      headers: {"Content-Type":"application/json"},
      body: json.encode(p.toJson()));
    if(res.statusCode==200||res.statusCode==201){
      return Prescription.fromJson(json.decode(res.body));
    }
    throw Exception("Failed to create prescription");
  }
}


