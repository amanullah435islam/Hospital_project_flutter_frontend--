

import 'package:flutter/material.dart';
import 'package:hospital_project/model/AppPayment.dart';
import 'package:hospital_project/model/Patient.dart';
import 'package:hospital_project/service/AppPaymentService.dart';
import 'package:hospital_project/service/PatientService.dart';

class AppPaymentProvider with ChangeNotifier {
 
    final AppPaymentService _paymentService = AppPaymentService();
    final PatientService _patientService = PatientService();
   
    List<AppPayment> _payments = [];
    List<Patient> _patients = [];
    bool _isLoading = false;

    List<AppPayment> get payments => _payments;
    List<Patient> get patients => _patients;
    bool get isLoading => _isLoading;

  Future<void> fetchPatients() async {
    try {
      _patients = await _patientService.getPatients();
      notifyListeners();
    } catch (e) {
      throw Exception('Failed to fetch patients: $e');
    }
  }



  Future<void> fetchAppPayments() async {
    _isLoading = true;
    notifyListeners();

    try {
      _payments = await _paymentService.getAppPayments();
    } catch (e) {
      print('Error fetching payments: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

    // Add appointment and refresh list
  Future<void> addPayment(AppPayment payment) async {
    try {
      final newAppPayment = await _paymentService.createAppoPayment(payment);
      _payments.add(newAppPayment);
      await fetchPatients();  // refresh list after add
      notifyListeners();
    } catch (e) {
      throw Exception('Failed to add appointment: $e');
    }
  }
}
