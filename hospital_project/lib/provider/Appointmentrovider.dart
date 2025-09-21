

// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Appointment.dart';
// import 'package:hospital_project/model/Doctor.dart';
// import 'package:hospital_project/model/Patient.dart';
// import 'package:hospital_project/service/AppointmentService.dart';
// import 'package:hospital_project/service/DoctorService.dart';
// import 'package:hospital_project/service/PatientService.dart';
// import 'package:http/http.dart' as http;


// ////normal provider code & // ////appointment code refferece::::
// class AppointmentProvider with ChangeNotifier {
//   final Appointmentservice _appointmentService = Appointmentservice();
//   final Doctorservice _doctorService = Doctorservice();
//   final PatientService _patientService = PatientService();

//   List<Appointment> _appointments = [];
//   List<Doctor> _doctors = [];
//   List<Patient> _patients = [];

//   List<Appointment> get appointments => _appointments;
//   List<Doctor> get doctors => _doctors;
//   List<Patient> get patients => _patients;
// //get appointment::::
//   Future<void> fetchAppointments() async {
//     _appointments = await _appointmentService.getAppointments();
//     notifyListeners();
//   }

//   Future<void> fetchDoctors() async {
//     _doctors = await _doctorService.getDoctors();
//     notifyListeners();
//   }

//   Future<void> fetchPatients() async {
//     _patients = await _patientService.getPatients();
//     notifyListeners();
//   }

// //add appointment::::
//   Future<void> addAppointment(Appointment appointment) async {
//   final newAppointment = await _appointmentService.createAppointment(appointment);
//   _appointments.add(newAppointment);
//   // ✅ Optional: Re-fetch to get the latest data from backend
//   await fetchAppointments();
//   notifyListeners();
// }



// //////appointment data show and approved & cancell:::::
//  Future<void> updateAppointmentStatus(int appointmentId, int newStatus) async {
//     try {
//       // Create a partial updated Appointment object with new status
//       Appointment? oldAppointment = _appointments.firstWhere((a) => a.id == appointmentId);

//       Appointment updatedAppointment = oldAppointment.copyWith(status: newStatus);

//       // Call backend PUT to update status
//       final updated = await _appointmentService.updateAppointment(appointmentId, updatedAppointment);

//       // Update local list with updated appointment
//       int index = _appointments.indexWhere((a) => a.id == appointmentId);
//       if (index != -1) {
//         _appointments[index] = updated;
//         notifyListeners();
//       }
//     } catch (e) {
//       throw Exception('Failed to update appointment status: $e');
//     }
//   }



// ////approved data doctor dashboard show::::::backend approved data show::::

// //     final List jsonList = jsonDecode(response.body);
// //     appointments = jsonList.map((json) => Appointment.fromJson(json)).toList();
// //     notifyListeners();

// void setAppointments(List<Appointment> newAppointments) {
//     _appointments = newAppointments;
//     notifyListeners();
//   }

//   Future<void> fetchApprovedAppointments() async {
//     final response = await http.get(Uri.parse('http://localhost:8080/api/appointment/appointment/approve'));
//     if (response.statusCode == 200) {
//       final List jsonList = jsonDecode(response.body);
//       final List<Appointment> loadedAppointments = jsonList.map((json) => Appointment.fromJson(json)).toList();
//       setAppointments(loadedAppointments);  // use method to update
//     } else {
//       throw Exception('Failed to load approved appointments');
//     }
//   }
// }



import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hospital_project/model/Appointment.dart';
import 'package:hospital_project/model/Doctor.dart';
import 'package:hospital_project/model/Patient.dart';
import 'package:hospital_project/service/AppointmentService.dart';
import 'package:hospital_project/service/DoctorService.dart';
import 'package:hospital_project/service/PatientService.dart';
import 'package:http/http.dart' as http;



// ////provider help code & full card data show:::::
class AppointmentProvider with ChangeNotifier {
  final Appointmentservice _appointmentService = Appointmentservice();
  final Doctorservice _doctorService = Doctorservice();
  final PatientService _patientService = PatientService();

  List<Appointment> _appointments = [];
  List<Doctor> _doctors = [];
  List<Patient> _patients = [];

  List<Appointment> get appointments => _appointments;
  List<Doctor> get doctors => _doctors;
  List<Patient> get patients => _patients;

  // Fetch all appointments from backend
  Future<void> fetchAppointments() async {
    try {
      _appointments = await _appointmentService.getAppointments();
      notifyListeners();
    } catch (e) {
      // handle error, maybe log or show a message
      throw Exception('Failed to fetch appointments: $e');
    }
  }

  // Fetch all doctors from backend
  Future<void> fetchDoctors() async {
    try {
      _doctors = await _doctorService.getDoctors();
      notifyListeners();
    } catch (e) {
      throw Exception('Failed to fetch doctors: $e');
    }
  }

  // Fetch all patients from backend
  Future<void> fetchPatients() async {
    try {
      _patients = await _patientService.getPatients();
      notifyListeners();
    } catch (e) {
      throw Exception('Failed to fetch patients: $e');
    }
  }

  // Add appointment and refresh list
  Future<void> addAppointment(Appointment appointment) async {
    try {
      final newAppointment = await _appointmentService.createAppointment(appointment);
      _appointments.add(newAppointment);
      await fetchAppointments();  // refresh list after add
      notifyListeners();
    } catch (e) {
      throw Exception('Failed to add appointment: $e');
    }
  }

  // Update appointment status
  Future<void> updateAppointmentStatus(int appointmentId, int newStatus) async {
    try {
      final oldAppointment = _appointments.firstWhere((a) => a.id == appointmentId);
      final updatedAppointment = oldAppointment.copyWith(status: newStatus);

      final updated = await _appointmentService.updateAppointment(appointmentId, updatedAppointment);

      final index = _appointments.indexWhere((a) => a.id == appointmentId);
      if (index != -1) {
        _appointments[index] = updated;
        notifyListeners();
      }
    } catch (e) {
      throw Exception('Failed to update appointment status: $e');
    }
  }

  // Set appointments manually and notify
  void setAppointments(List<Appointment> newAppointments) {
    _appointments = newAppointments;
    notifyListeners();
  }

  // Fetch approved appointments from backend
  Future<void> fetchApprovedAppointments() async {
    try {
      final response = await http.get(Uri.parse('http://localhost:8080/api/appointment/appointment/approve'));
      if (response.statusCode == 200) {
        final List jsonList = jsonDecode(response.body);
        final loadedAppointments = jsonList.map((json) => Appointment.fromJson(json)).toList();
        setAppointments(loadedAppointments);
      } else {
        throw Exception('Failed to load approved appointments');
      }
    } catch (e) {
      throw Exception('Failed to fetch approved appointments: $e');
    }
  }
}
