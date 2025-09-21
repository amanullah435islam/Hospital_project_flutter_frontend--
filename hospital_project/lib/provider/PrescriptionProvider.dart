import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../model/Prescription.dart';

class PrescriptionProvider with ChangeNotifier {
  List<Prescription> _allPrescriptions = [];
  bool isLoading = false;

  List<Prescription> get allPrescriptions => _allPrescriptions;

  // fetch from backend API
  Future<void> fetchPrescriptionsFromAPI() async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('http://localhost:8080/api/prescription/prescription'), // Replace with your API
      );

      if (response.statusCode == 200) {
        List jsonData = json.decode(response.body);
        _allPrescriptions = jsonData.map((e) => Prescription.fromJson(e)).toList();
      } else {
        _allPrescriptions = [];
        // handle error
        print('Failed to fetch prescriptions');
      }
    } catch (e) {
      _allPrescriptions = [];
      print('Error fetching prescriptions: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  List<Prescription> getPrescriptionsByPatient(int patientId) {
    return _allPrescriptions.where((p) => p.patientId == patientId).toList();
  }
}
