import 'dart:convert';
import 'package:hospital_project/model/Doctor.dart';
import 'package:http/http.dart' as http;

class Doctorservice{

  final String baseUrl = 'http://localhost:8080/api/doctor';

Future<List<Doctor>> getDoctors() async {
  final response = await http.get(Uri.parse(baseUrl));
  print('Response: ${response.body}'); // <-- এটা দাও
  List jsonResponse = json.decode(response.body);
  return jsonResponse.map((doctor) => Doctor.fromJson(doctor)).toList();
}

}