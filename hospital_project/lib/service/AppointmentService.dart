
import 'dart:convert';
import 'package:hospital_project/model/Appointment.dart';
import 'package:http/http.dart' as http;

class Appointmentservice {

  final String baseUrl = 'http://localhost:8080/api/appointment/appointment';

  Future<List<Appointment>> getAppointments() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((appointment) => Appointment.fromJson(appointment)).toList();
    } else {
      throw Exception('Failed to load appointments');
    }
  }


//add appointment:
  Future<Appointment> createAppointment(Appointment appointment) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(appointment.toJson()),
    );
    if (response.statusCode == 200) {
      return Appointment.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to create Appointment');
    }
  }





////////appointment data show and approved & cancell:::::
 Future<Appointment> updateAppointment(int id, Appointment appointment) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(appointment.toJson()),
    );
    if (response.statusCode == 200) {
      return Appointment.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to update appointment');
    }
  }
}
