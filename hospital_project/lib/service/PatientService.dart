import 'dart:convert';
import 'package:hospital_project/model/Patient.dart';
import 'package:http/http.dart' as http;

class PatientService {

  final String baseUrl = 'http://localhost:8080/api/patient';

  Future<List<Patient>> getPatients() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((patient) => Patient.fromJson(patient)).toList();
    } else {
      throw Exception('Failed to load patients');
    }
  }

}
