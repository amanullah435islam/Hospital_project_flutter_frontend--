
import 'package:flutter/material.dart';
import 'package:hospital_project/model/Patient.dart';
import 'package:hospital_project/service/PatientService.dart';



class PatientProvider with ChangeNotifier {
  final PatientService _patientService = PatientService();
  List<Patient> _patients = [];
  bool _isLoading = false;

  List<Patient> get patients => _patients;
  bool get isLoading => _isLoading;

  Future<void> fetchPatients() async {
    _isLoading = true;
    notifyListeners();

    try {
      _patients = await _patientService.getPatients();
    } catch (e) {
      print('Error fetching patients: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
