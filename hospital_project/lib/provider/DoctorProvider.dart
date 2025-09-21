import 'package:flutter/material.dart';
import 'package:hospital_project/model/Doctor.dart';
import 'package:hospital_project/service/DoctorService.dart';

class DoctorProvider with ChangeNotifier {

  final Doctorservice _doctorService = Doctorservice();
  List<Doctor> _doctors = [];
  List<Doctor> get doctors => _doctors;

  Future<void> fetchDoctors() async {
      _doctors = await _doctorService.getDoctors();
      notifyListeners();
  }

}