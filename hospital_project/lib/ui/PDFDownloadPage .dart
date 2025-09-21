// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class PDFDownloadPage extends StatelessWidget {
//   const PDFDownloadPage({super.key});

//   Future<Uint8List> _generatePdf() async {
//     final pdf = pw.Document();

//     pdf.addPage(
//       pw.Page(
//         build: (pw.Context context) {
//           return pw.Center(
//             child: pw.Text(
//               'Doctor Prescription Report\n\nThis is your generated PDF file.',
//               style: pw.TextStyle(fontSize: 20),
//               textAlign: pw.TextAlign.center,
//             ),
//           );
//         },
//       ),
//     );

//     return pdf.save();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Download PDF Example")),
//       body: Center(
//         child: ElevatedButton.icon(
//           icon: const Icon(Icons.download),
//           label: const Text("Download PDF"),
//           onPressed: () async {
//             final pdfFile = await _generatePdf();

//             // Save & Share PDF
//             await Printing.sharePdf(
//               bytes: pdfFile,
//               filename: 'prescription.pdf',
//             );
//           },
//         ),
//       ),
//     );
//   }
// }


import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:hospital_project/model/Appointment.dart';
import 'package:hospital_project/model/Doctor.dart';
import 'package:hospital_project/model/Patient.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PDFDownloadPage extends StatelessWidget {
  final Doctor doctor;
  final Patient patient;
  final Appointment appointment;
  final List<Map<String, dynamic>> medicines;
  final List<Map<String, dynamic>> tests;

  const PDFDownloadPage({required this.appointment, required this.medicines, required this.tests,required this.doctor, required this.patient});

  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            children: [
              // 1. Patient Details Card as PDF
              pw.Text('Patient Details', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
              pw.Text('ID: ${patient.id}'),
              pw.Text('Code: ${patient.patientCode}'),
              pw.Text('Age: ${patient.age}'),
              pw.Text('DOB: ${patient.dob != null ?patient.dob!.toLocal().toString().split(' ')[0]: ''}'),
              pw.Text('Gender: ${patient.gender}'),
              pw.Text('Contact: ${patient.phone}'),
              pw.Text('Last Visit: ${patient.lastVisit != null ? patient.lastVisit!.toLocal().toString().split(' ')[0] : ''}'),
              pw.SizedBox(height: 20),          

              // 2. Doctor Details Card as PDF
              pw.Text('Doctor Details', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
              pw.Text('ID: ${doctor.id}'),
              pw.Text('Code: ${doctor.doctorCode}'),
              pw.Text('Name: ${doctor.doctorName}'),
              pw.Text('Specialize: ${doctor.specialize}'),
              pw.Text('Contact: ${doctor.contact}'),
              pw.Text('Availability: ${doctor.availability}'),
              pw.Text('Email: ${doctor.email}'),
              pw.Text('Room Number: ${doctor.roomNumber}'),
              pw.SizedBox(height: 20),

             // 3. Appointment Details Card as PDF
              pw.Text('Appointment Details', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
              pw.Text('ID: ${appointment.id}'),
              pw.Text('Appointment Code: ${appointment.appointmentCode}'),
              pw.Text('Department: ${appointment.department}'),
              pw.Text('Date: ${patient.dob != null ?patient.dob!.toLocal().toString().split(' ')[0]: ''}'),
              pw.Text('Status: ${appointment.status}'),
              pw.Text('Medical History: ${appointment.madicleHistry}'),
              pw.Text('Booking Date: ${patient.lastVisit != null ? patient.lastVisit!.toLocal().toString().split(' ')[0] : ''}'),
              pw.Text('Payment Status: ${appointment.paymentStatus}'),
              pw.SizedBox(height: 20),

              // 4. Medicines Table as PDF
              pw.Text('Prescribed Medicines', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
              pw.Table.fromTextArray(
                headers: ['Code', 'Name', 'Dose', 'Frequency', 'Duration'],
                data: medicines.map((med) => [
                  med['medicineCode'],
                  med['medicineName'],
                  med['dose'],
                  med['frequency'],
                  med['duration'],
                ]).toList(),
              ),

              // 5. Tests Table as PDF
              pw.Text('Diagnostic Tests', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
              pw.Table.fromTextArray(
                headers: ['Test Code', 'Test Name', 'Test Type', 'Description', 'Unit', 'Normal Range'],
                data: tests.map((test) => [
                  test['testCode'],
                  test['testName'],
                  test['testType'],
                  test['description'],
                  test['unit'],
                  test['normalRange'],
                ]).toList(),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Download PDF")),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final pdfBytes = await _generatePdf();
            await Printing.sharePdf(
              bytes: pdfBytes,
              filename: 'prescription_${patient.patientName}.pdf',
            );
          },
          child: const Text("Download PDF"),
        ),
      ),
    );
  }
}