

// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Appointment.dart';
// import 'package:hospital_project/model/Doctor.dart';
// import 'package:hospital_project/model/Patient.dart';

// /// Example of next page to receive data
// class Prescription_pdf extends StatelessWidget {
//   final Doctor doctor;
//   final Patient patient;
//   final Appointment appointment;
//   final String medicine;
//   final String labTest;

//   const Prescription_pdf({
//     Key? key,
//     required this.doctor,
//     required this.patient,
//     required this.appointment,
//     required this.medicine,
//     required this.labTest,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Prescription Summary")),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Text(
//           "Doctor: ${doctor.doctorName}\n"
//           "Patient: ${patient.patientName}\n"
//           "Appointment: ${appointment.appointmentCode}\n"
//           "Medicine: $medicine\n"
//           "Lab Test: $labTest",
//           style: TextStyle(fontSize: 16),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:hospital_project/model/Appointment.dart';
import 'package:hospital_project/model/Doctor.dart';
import 'package:hospital_project/model/Patient.dart';

class Prescription_pdf extends StatelessWidget {
  final Doctor doctor;
  final Patient patient;
  final Appointment appointment;
  final List<Map<String, dynamic>> medicines;
  final List<Map<String, dynamic>> tests;

  const Prescription_pdf({
    Key? key,
    required this.doctor,
    required this.patient,
    required this.appointment,
    required this.medicines,
    required this.tests,
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Prescription Summary")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text("Doctor: ${doctor.doctorName}"),
            Text("Patient: ${patient.patientName}"),
            Text("Appointment Code: ${appointment.appointmentCode}"),
            const SizedBox(height: 16),
            const Text("Medicines:", style: TextStyle(fontWeight: FontWeight.bold)),
            ...medicines.map((m) => Text("${m['medicineName']} - ${m['dose']} ${m['frequency']}")),
            const SizedBox(height: 16),
            const Text("Lab Tests:", style: TextStyle(fontWeight: FontWeight.bold)),
            ...tests.map((t) => Text("${t['testName']} (${t['testType']})")),
          ],
        ),
      ),
    );
  }
}


// class Prescription_pdf extends StatelessWidget {
//   final Doctor doctor;
//   final Patient patient;
//   final Appointment appointment;
//   final List<Map<String, dynamic>> medicines;
//   final List<Map<String, dynamic>> tests;

//   const Prescription_pdf({
//     Key? key,
//     required this.doctor,
//     required this.patient,
//     required this.appointment,
//     required this.medicines,
//     required this.tests,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Prescription PDF')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Text('Doctor: ${doctor.doctorName}'),
//             Text('Patient: ${patient.patientName}'),
//             Text('Appointment: ${appointment.appointmentCode}'),
//             Text('Medicines: ${medicines.length}'),
//             Text('Tests: ${tests.length}'),
//           ],
//         ),
//       ),
//     );
//   }
// }
