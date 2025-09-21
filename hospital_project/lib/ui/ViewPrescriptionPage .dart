// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Doctor.dart';
// import 'package:hospital_project/model/Patient.dart';
// import 'package:hospital_project/model/Appointment.dart';
// import 'package:hospital_project/ui/PDFDownloadPage%20.dart';

// class ViewPrescriptionPage extends StatelessWidget {
//   final Doctor doctor;
//   final Patient patient;
//   final Appointment appointment;
//   final List<Map<String, dynamic>> medicines;
//   final List<Map<String, dynamic>> tests;

//   const ViewPrescriptionPage({
//     Key? key,
//     required this.doctor,
//     required this.patient,
//     required this.appointment,
//     required this.medicines,
//     required this.tests,
//   }) : super(key: key);

//   Widget _buildInfoRow(String label, dynamic value, bool isMobile) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: isMobile ? 80 : 120,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: isMobile ? 14 : 16,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value?.toString() ?? '',
//               style: TextStyle(fontSize: isMobile ? 14 : 16),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isMobile = MediaQuery.of(context).size.width < 600;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('View Prescription'),
//         centerTitle: isMobile,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(isMobile ? 8 : 16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(isMobile ? 8 : 12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Patient Details",
//                         style: Theme.of(context).textTheme.titleMedium),
//                     _buildInfoRow("ID:", patient.id, isMobile),
//                     _buildInfoRow("Name:", patient.patientName, isMobile),
//                     _buildInfoRow("Age:", patient.age, isMobile),
//                     _buildInfoRow("Gender:", patient.gender, isMobile),
//                     _buildInfoRow("Contact:", patient.phone, isMobile),
//                   ],
//                 ),
//               ),
//             ),

//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(isMobile ? 8 : 12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Doctor Details",
//                         style: Theme.of(context).textTheme.titleMedium),
//                     _buildInfoRow("ID:", doctor.id, isMobile),
//                     _buildInfoRow("Name:", doctor.doctorName, isMobile),
//                     _buildInfoRow("Specialization:", doctor.specialize, isMobile),
//                     _buildInfoRow("Contact:", doctor.contact, isMobile),
//                     _buildInfoRow("Email:", doctor.email, isMobile),
//                   ],
//                 ),
//               ),
//             ),

//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(isMobile ? 8 : 12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Appointment Details",
//                         style: Theme.of(context).textTheme.titleMedium),
//                     _buildInfoRow("ID:", appointment.id, isMobile),
//                     _buildInfoRow("Code:", appointment.appointmentCode, isMobile),
//                     _buildInfoRow("Date:", appointment.date, isMobile),
//                     _buildInfoRow("Department:", appointment.department, isMobile),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 12),
//             Text("Prescribed Medicines",
//                 style: Theme.of(context).textTheme.titleMedium),
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: DataTable(
//                 columns: const [
//                   DataColumn(label: Text('Code')),
//                   DataColumn(label: Text('Name')),
//                   DataColumn(label: Text('Dose')),
//                   DataColumn(label: Text('Frequency')),
//                   DataColumn(label: Text('Duration')),
//                 ],
//                 rows: medicines.map((med) {
//                   return DataRow(cells: [
//                     DataCell(Text(med['medicineCode'] ?? '')),
//                     DataCell(Text(med['medicineName'] ?? '')),
//                     DataCell(Text(med['dose'] ?? '')),
//                     DataCell(Text(med['frequency'] ?? '')),
//                     DataCell(Text(med['duration'] ?? '')),
//                   ]);
//                 }).toList(),
//               ),
//             ),

//             const SizedBox(height: 12),
//             Text("Diagnostic Tests",
//                 style: Theme.of(context).textTheme.titleMedium),
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: DataTable(
//                 columns: const [
//                   DataColumn(label: Text('Test Code')),
//                   DataColumn(label: Text('Test Name')),
//                   DataColumn(label: Text('Test Type')),
//                   DataColumn(label: Text('Description')),
//                   DataColumn(label: Text('Unit')),
//                   DataColumn(label: Text('Normal Range')),
//                 ],
//                 rows: tests.map((test) {
//                   return DataRow(cells: [
//                     DataCell(Text(test['testCode'] ?? '')),
//                     DataCell(Text(test['testName'] ?? '')),
//                     DataCell(Text(test['testType'] ?? '')),
//                     DataCell(Text(test['description'] ?? '')),
//                     DataCell(Text(test['unit'] ?? '')),
//                     DataCell(Text(test['normalRange'] ?? '')),
//                   ]);
//                 }).toList(),
//               ),
//             ),

//             const SizedBox(height: 16),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: () {
//                     Navigator.push(
//                             context,
//                             MaterialPageRoute(                            
//                               builder: (_) => PDFDownloadPage(
//                                     // Pass as List<Map>
//                                     doctor: doctor,
//                                     patient: patient,
//                                     appointment: appointment,
//                                     medicines: medicines,
//                                     tests: tests,
//                               ),
//                             ),
//                           ); 
//                       },
//                 icon: const Icon(Icons.picture_as_pdf),
//                 label: const Text("Download PDF"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




// import 'dart:typed_data';

// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Appointment.dart';
// import 'package:hospital_project/model/Doctor.dart';
// import 'package:hospital_project/model/Patient.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';
// ///./view + pdf code but some mistake or error:::::::::::SingleChildScrollView() <no import>:::::
// class ViewPrescriptionPage extends StatelessWidget {
//   final Doctor doctor;
//   final Patient patient;
//   final Appointment appointment;
//   final List<Map<String, dynamic>> medicines;
//   final List<Map<String, dynamic>> tests;

//   const ViewPrescriptionPage({
//     Key? key,
//     required this.doctor,
//     required this.patient,
//     required this.appointment,
//     required this.medicines,
//     required this.tests,
//   }) : super(key: key);

//   // ---------------- Info Row for UI ----------------
//   Widget _buildInfoRow(String label, dynamic value, bool isMobile) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: isMobile ? 80 : 120,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: isMobile ? 14 : 16,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value?.toString() ?? '',
//               style: TextStyle(fontSize: isMobile ? 14 : 16),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ---------------- Generate PDF ----------------
//   Future<Uint8List> _generatePdf() async {
//     final pdf = pw.Document();

//     pdf.addPage(
//       pw.Page(
//         build: (pw.Context context) {
//           return pw.SingleChildScrollView(
//             child: pw.Column(
//               crossAxisAlignment: pw.CrossAxisAlignment.start,
//               children: [
//                 // Patient Details
//                 pw.Text('Patient Details', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
//                 pw.Text('ID: ${patient.id}'),
//                 pw.Text('Name: ${patient.patientName}'),
//                 pw.Text('Age: ${patient.age}'),
//                 pw.Text('Gender: ${patient.gender}'),
//                 pw.Text('Contact: ${patient.phone}'),
//                 pw.SizedBox(height: 15),

//                 // Doctor Details
//                 pw.Text('Doctor Details', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
//                 pw.Text('ID: ${doctor.id}'),
//                 pw.Text('Name: ${doctor.doctorName}'),
//                 pw.Text('Specialization: ${doctor.specialize}'),
//                 pw.Text('Contact: ${doctor.contact}'),
//                 pw.Text('Email: ${doctor.email}'),
//                 pw.SizedBox(height: 15),

//                 // Appointment Details
//                 pw.Text('Appointment Details', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
//                 pw.Text('ID: ${appointment.id}'),
//                 pw.Text('Appointment Code: ${appointment.appointmentCode}'),
//                 pw.Text('Department: ${appointment.department}'),
//                 pw.Text('Date: ${appointment.date}'),
//                 pw.Text('Status: ${appointment.status}'),
//                 pw.Text('Medical History: ${appointment.madicleHistry}'),
//                 pw.Text('Payment Status: ${appointment.paymentStatus}'),
//                 pw.SizedBox(height: 15),

//                 // Medicines Table
//                 pw.Text('Prescribed Medicines', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
//                 pw.Table.fromTextArray(
//                   headers: ['Code', 'Name', 'Dose', 'Frequency', 'Duration'],
//                   data: medicines.map((med) => [
//                     med['medicineCode'],
//                     med['medicineName'],
//                     med['dose'],
//                     med['frequency'],
//                     med['duration'],
//                   ]).toList(),
//                 ),
//                 pw.SizedBox(height: 15),

//                 // Tests Table
//                 pw.Text('Diagnostic Tests', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
//                 pw.Table.fromTextArray(
//                   headers: ['Test Code', 'Test Name', 'Test Type', 'Description', 'Unit', 'Normal Range'],
//                   data: tests.map((test) => [
//                     test['testCode'],
//                     test['testName'],
//                     test['testType'],
//                     test['description'],
//                     test['unit'],
//                     test['normalRange'],
//                   ]).toList(),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );

//     return pdf.save();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isMobile = MediaQuery.of(context).size.width < 600;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('View Prescription'),
//         centerTitle: isMobile,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(isMobile ? 8 : 16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // ---------------- Patient Card ----------------
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(isMobile ? 8 : 12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Patient Details", style: Theme.of(context).textTheme.titleMedium),
//                     _buildInfoRow("ID:", patient.id, isMobile),
//                     _buildInfoRow("Name:", patient.patientName, isMobile),
//                     _buildInfoRow("Age:", patient.age, isMobile),
//                     _buildInfoRow("Gender:", patient.gender, isMobile),
//                     _buildInfoRow("Contact:", patient.phone, isMobile),
//                   ],
//                 ),
//               ),
//             ),

//             // ---------------- Doctor Card ----------------
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(isMobile ? 8 : 12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Doctor Details", style: Theme.of(context).textTheme.titleMedium),
//                     _buildInfoRow("ID:", doctor.id, isMobile),
//                     _buildInfoRow("Name:", doctor.doctorName, isMobile),
//                     _buildInfoRow("Specialization:", doctor.specialize, isMobile),
//                     _buildInfoRow("Contact:", doctor.contact, isMobile),
//                     _buildInfoRow("Email:", doctor.email, isMobile),
//                   ],
//                 ),
//               ),
//             ),

//             // ---------------- Appointment Card ----------------
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(isMobile ? 8 : 12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Appointment Details", style: Theme.of(context).textTheme.titleMedium),
//                     _buildInfoRow("ID:", appointment.id, isMobile),
//                     _buildInfoRow("Code:", appointment.appointmentCode, isMobile),
//                     _buildInfoRow("Date:", appointment.date, isMobile),
//                     _buildInfoRow("Department:", appointment.department, isMobile),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 12),
//             // ---------------- Medicines Table ----------------
//             Text("Prescribed Medicines", style: Theme.of(context).textTheme.titleMedium),
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: DataTable(
//                 columns: const [
//                   DataColumn(label: Text('Code')),
//                   DataColumn(label: Text('Name')),
//                   DataColumn(label: Text('Dose')),
//                   DataColumn(label: Text('Frequency')),
//                   DataColumn(label: Text('Duration')),
//                 ],
//                 rows: medicines.map((med) {
//                   return DataRow(cells: [
//                     DataCell(Text(med['medicineCode'] ?? '')),
//                     DataCell(Text(med['medicineName'] ?? '')),
//                     DataCell(Text(med['dose'] ?? '')),
//                     DataCell(Text(med['frequency'] ?? '')),
//                     DataCell(Text(med['duration'] ?? '')),
//                   ]);
//                 }).toList(),
//               ),
//             ),

//             const SizedBox(height: 12),
//             // ---------------- Tests Table ----------------
//             Text("Diagnostic Tests", style: Theme.of(context).textTheme.titleMedium),
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: DataTable(
//                 columns: const [
//                   DataColumn(label: Text('Test Code')),
//                   DataColumn(label: Text('Test Name')),
//                   DataColumn(label: Text('Test Type')),
//                   DataColumn(label: Text('Description')),
//                   DataColumn(label: Text('Unit')),
//                   DataColumn(label: Text('Normal Range')),
//                 ],
//                 rows: tests.map((test) {
//                   return DataRow(cells: [
//                     DataCell(Text(test['testCode'] ?? '')),
//                     DataCell(Text(test['testName'] ?? '')),
//                     DataCell(Text(test['testType'] ?? '')),
//                     DataCell(Text(test['description'] ?? '')),
//                     DataCell(Text(test['unit'] ?? '')),
//                     DataCell(Text(test['normalRange'] ?? '')),
//                   ]);
//                 }).toList(),
//               ),
//             ),

//             const SizedBox(height: 16),
//             // ---------------- Download PDF Button ----------------
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: () async {
//                   final pdfBytes = await _generatePdf();
//                   await Printing.sharePdf(
//                     bytes: pdfBytes,
//                     filename: 'prescription_${patient.patientName}.pdf',
//                   );
//                 },
//                 icon: const Icon(Icons.picture_as_pdf),
//                 label: const Text("Download PDF"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }







// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Appointment.dart';
// import 'package:hospital_project/model/Doctor.dart';
// import 'package:hospital_project/model/Patient.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// ///./view + pdf code no colorful:::::::::::normal code:::::
// class ViewPrescriptionPage extends StatelessWidget {
//   final Doctor doctor;
//   final Patient patient;
//   final Appointment appointment;
//   final List<Map<String, dynamic>> medicines;
//   final List<Map<String, dynamic>> tests;

//   const ViewPrescriptionPage({
//     Key? key,
//     required this.doctor,
//     required this.patient,
//     required this.appointment,
//     required this.medicines,
//     required this.tests,
//   }) : super(key: key);

//   // ---------------- Info Row for UI ----------------
//   Widget _buildInfoRow(String label, dynamic value, bool isMobile) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: isMobile ? 80 : 120,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: isMobile ? 14 : 16,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value?.toString() ?? '',
//               style: TextStyle(fontSize: isMobile ? 14 : 16),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ---------------- Generate PDF ----------------
//   Future<Uint8List> _generatePdf() async {
//     final pdf = pw.Document();

//     pdf.addPage(
//       pw.Page(
//         build: (pw.Context context) {
//           return pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               // Patient Details
//               pw.Text('Patient Details',
//                   style: pw.TextStyle(
//                       fontSize: 18, fontWeight: pw.FontWeight.bold)),
//               pw.Text('ID: ${patient.id}'),
//               pw.Text('Name: ${patient.patientName}'),
//               pw.Text('Age: ${patient.age}'),
//               pw.Text('Gender: ${patient.gender}'),
//               pw.Text('Contact: ${patient.phone}'),
//               pw.SizedBox(height: 15),

//               // Doctor Details
//               pw.Text('Doctor Details',
//                   style: pw.TextStyle(
//                       fontSize: 18, fontWeight: pw.FontWeight.bold)),
//               pw.Text('ID: ${doctor.id}'),
//               pw.Text('Name: ${doctor.doctorName}'),
//               pw.Text('Specialization: ${doctor.specialize}'),
//               pw.Text('Contact: ${doctor.contact}'),
//               pw.Text('Email: ${doctor.email}'),
//               pw.SizedBox(height: 15),

//               // Appointment Details
//               pw.Text('Appointment Details',
//                   style: pw.TextStyle(
//                       fontSize: 18, fontWeight: pw.FontWeight.bold)),
//               pw.Text('ID: ${appointment.id}'),
//               pw.Text('Appointment Code: ${appointment.appointmentCode}'),
//               pw.Text('Department: ${appointment.department}'),
//               pw.Text('Date: ${appointment.date}'),
//               pw.Text('Status: ${appointment.status}'),
//               pw.Text('Medical History: ${appointment.madicleHistry}'),
//               pw.Text('Payment Status: ${appointment.paymentStatus}'),
//               pw.SizedBox(height: 15),

//               // Medicines Table
//               pw.Text('Prescribed Medicines',
//                   style: pw.TextStyle(
//                       fontSize: 18, fontWeight: pw.FontWeight.bold)),
//               pw.Table.fromTextArray(
//                 headers: ['Code', 'Name', 'Dose', 'Frequency', 'Duration'],
//                 data: medicines
//                     .map((med) => [
//                           med['medicineCode'],
//                           med['medicineName'],
//                           med['dose'],
//                           med['frequency'],
//                           med['duration'],
//                         ])
//                     .toList(),
//               ),
//               pw.SizedBox(height: 15),

//               // Tests Table
//               pw.Text('Diagnostic Tests',
//                   style: pw.TextStyle(
//                       fontSize: 18, fontWeight: pw.FontWeight.bold)),
//               pw.Table.fromTextArray(
//                 headers: [
//                   'Test Code',
//                   'Test Name',
//                   'Test Type',
//                   'Description',
//                   'Unit',
//                   'Normal Range'
//                 ],
//                 data: tests
//                     .map((test) => [
//                           test['testCode'],
//                           test['testName'],
//                           test['testType'],
//                           test['description'],
//                           test['unit'],
//                           test['normalRange'],
//                         ])
//                     .toList(),
//               ),
//             ],
//           );
//         },
//       ),
//     );

//     return pdf.save();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isMobile = MediaQuery.of(context).size.width < 600;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('View Prescription'),
//         centerTitle: isMobile,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(isMobile ? 8 : 16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // ---------------- Patient Card ----------------
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(isMobile ? 8 : 12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Patient Details",
//                         style: Theme.of(context).textTheme.titleMedium),
//                     _buildInfoRow("ID:", patient.id, isMobile),
//                     _buildInfoRow("Name:", patient.patientName, isMobile),
//                     _buildInfoRow("Age:", patient.age, isMobile),
//                     _buildInfoRow("Gender:", patient.gender, isMobile),
//                     _buildInfoRow("Contact:", patient.phone, isMobile),
//                   ],
//                 ),
//               ),
//             ),

//             // ---------------- Doctor Card ----------------
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(isMobile ? 8 : 12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Doctor Details",
//                         style: Theme.of(context).textTheme.titleMedium),
//                     _buildInfoRow("ID:", doctor.id, isMobile),
//                     _buildInfoRow("Name:", doctor.doctorName, isMobile),
//                     _buildInfoRow("Specialization:", doctor.specialize, isMobile),
//                     _buildInfoRow("Contact:", doctor.contact, isMobile),
//                     _buildInfoRow("Email:", doctor.email, isMobile),
//                   ],
//                 ),
//               ),
//             ),

//             // ---------------- Appointment Card ----------------
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(isMobile ? 8 : 12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Appointment Details",
//                         style: Theme.of(context).textTheme.titleMedium),
//                     _buildInfoRow("ID:", appointment.id, isMobile),
//                     _buildInfoRow("Code:", appointment.appointmentCode, isMobile),
//                     _buildInfoRow("Date:", appointment.date, isMobile),
//                     _buildInfoRow("Department:", appointment.department, isMobile),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 12),

//             // ---------------- Medicines Table ----------------
//             Text("Prescribed Medicines",
//                 style: Theme.of(context).textTheme.titleMedium),
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: DataTable(
//                 columns: const [
//                   DataColumn(label: Text('Code')),
//                   DataColumn(label: Text('Name')),
//                   DataColumn(label: Text('Dose')),
//                   DataColumn(label: Text('Frequency')),
//                   DataColumn(label: Text('Duration')),
//                 ],
//                 rows: medicines.map((med) {
//                   return DataRow(cells: [
//                     DataCell(Text(med['medicineCode'] ?? '')),
//                     DataCell(Text(med['medicineName'] ?? '')),
//                     DataCell(Text(med['dose'] ?? '')),
//                     DataCell(Text(med['frequency'] ?? '')),
//                     DataCell(Text(med['duration'] ?? '')),
//                   ]);
//                 }).toList(),
//               ),
//             ),

//             const SizedBox(height: 12),

//             // ---------------- Tests Table ----------------
//             Text("Diagnostic Tests",
//                 style: Theme.of(context).textTheme.titleMedium),
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: DataTable(
//                 columns: const [
//                   DataColumn(label: Text('Test Code')),
//                   DataColumn(label: Text('Test Name')),
//                   DataColumn(label: Text('Test Type')),
//                   DataColumn(label: Text('Description')),
//                   DataColumn(label: Text('Unit')),
//                   DataColumn(label: Text('Normal Range')),
//                 ],
//                 rows: tests.map((test) {
//                   return DataRow(cells: [
//                     DataCell(Text(test['testCode'] ?? '')),
//                     DataCell(Text(test['testName'] ?? '')),
//                     DataCell(Text(test['testType'] ?? '')),
//                     DataCell(Text(test['description'] ?? '')),
//                     DataCell(Text(test['unit'] ?? '')),
//                     DataCell(Text(test['normalRange'] ?? '')),
//                   ]);
//                 }).toList(),
//               ),
//             ),

//             const SizedBox(height: 16),

//             // ---------------- Download PDF Button ----------------
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: () async {
//                   final pdfBytes = await _generatePdf();
//                   await Printing.sharePdf(
//                     bytes: pdfBytes,
//                     filename: 'prescription_${patient.patientName}.pdf',
//                   );
//                 },
//                 icon: const Icon(Icons.picture_as_pdf),
//                 label: const Text("Download PDF"),
//               ),
//             ),
//           ],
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
///./view + pdf code no colorful:::::::::::normal code:::::
class ViewPrescriptionWithPdfPage extends StatelessWidget {
  final Doctor doctor;
  final Patient patient;
  final Appointment appointment;
  final List<Map<String, dynamic>> medicines;
  final List<Map<String, dynamic>> tests;

  const ViewPrescriptionWithPdfPage({
    Key? key,
    required this.doctor,
    required this.patient,
    required this.appointment,
    required this.medicines,
    required this.tests,
  }) : super(key: key);

  Widget _buildInfoRow(String label, dynamic value, bool isMobile) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: isMobile ? 80 : 120,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: isMobile ? 14 : 16,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value?.toString() ?? '',
              style: TextStyle(fontSize: isMobile ? 14 : 16),
            ),
          ),
        ],
      ),
    );
  }

  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        build: (pw.Context context) {
          return [
            // Patient Details
            pw.Header(level: 1, text: 'Patient Details'),
            pw.Bullet(text: 'ID: ${patient.id}'),
            pw.Bullet(text: 'Name: ${patient.patientName}'),
            pw.Bullet(text: 'Age: ${patient.age}'),
            pw.Bullet(text: 'Gender: ${patient.gender}'),
            pw.Bullet(text: 'Contact: ${patient.phone}'),

            // Doctor Details
            pw.Header(level: 1, text: 'Doctor Details'),
            pw.Bullet(text: 'ID: ${doctor.id}'),
            pw.Bullet(text: 'Name: ${doctor.doctorName}'),
            pw.Bullet(text: 'Specialization: ${doctor.specialize}'),
            pw.Bullet(text: 'Contact: ${doctor.contact}'),

            // Appointment Details
            pw.Header(level: 1, text: 'Appointment Details'),
            pw.Bullet(text: 'ID: ${appointment.id}'),
            pw.Bullet(text: 'Code: ${appointment.appointmentCode}'),
            pw.Bullet(text: 'Department: ${appointment.department}'),
            pw.Bullet(text: 'Status: ${appointment.status}'),

            // Medicines Table
            pw.Header(level: 1, text: 'Prescribed Medicines'),
            pw.Table.fromTextArray(
              headers: ['Code', 'Name', 'Dose', 'Frequency', 'Duration'],
              data: medicines
                  .map((med) => [
                        med['medicineCode'] ?? '',
                        med['medicineName'] ?? '',
                        med['dose'] ?? '',
                        med['frequency'] ?? '',
                        med['duration'] ?? '',
                      ])
                  .toList(),
            ),

            // Tests Table
            pw.Header(level: 1, text: 'Diagnostic Tests'),
            pw.Table.fromTextArray(
              headers: ['Code', 'Name', 'Type', 'Description', 'Unit', 'Normal Range'],
              data: tests
                  .map((test) => [
                        test['testCode'] ?? '',
                        test['testName'] ?? '',
                        test['testType'] ?? '',
                        test['description'] ?? '',
                        test['unit'] ?? '',
                        test['normalRange'] ?? '',
                      ])
                  .toList(),
            ),
          ];
        },
      ),
    );

    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(title: const Text('View Prescription')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 8 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Patient Details
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: EdgeInsets.all(isMobile ? 8 : 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Patient Details",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: Colors.blue[800], fontWeight: FontWeight.bold)),
                    _buildInfoRow("ID:", patient.id, isMobile),
                    _buildInfoRow("Name:", patient.patientName, isMobile),
                    _buildInfoRow("Age:", patient.age, isMobile),
                    _buildInfoRow("Gender:", patient.gender, isMobile),
                    _buildInfoRow("Contact:", patient.phone, isMobile),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Doctor Details
            Card(
              color: Colors.green[50],
              child: Padding(
                padding: EdgeInsets.all(isMobile ? 8 : 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Doctor Details",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: Colors.green[800], fontWeight: FontWeight.bold)),
                    _buildInfoRow("ID:", doctor.id, isMobile),
                    _buildInfoRow("Name:", doctor.doctorName, isMobile),
                    _buildInfoRow("Specialization:", doctor.specialize, isMobile),
                    _buildInfoRow("Contact:", doctor.contact, isMobile),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Appointment Details
            Card(
              color: Colors.orange[50],
              child: Padding(
                padding: EdgeInsets.all(isMobile ? 8 : 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Appointment Details",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: Colors.orange[800], fontWeight: FontWeight.bold)),
                    _buildInfoRow("ID:", appointment.id, isMobile),
                    _buildInfoRow("Code:", appointment.appointmentCode, isMobile),
                    _buildInfoRow("Department:", appointment.department, isMobile),
                    _buildInfoRow("Status:", appointment.status, isMobile),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Medicines Table
            Text("Prescribed Medicines",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: Colors.purple[800], fontWeight: FontWeight.bold)),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('Code')),
                  DataColumn(label: Text('Name')),
                  DataColumn(label: Text('Dose')),
                  DataColumn(label: Text('Frequency')),
                  DataColumn(label: Text('Duration')),
                ],
                rows: medicines.map((med) {
                  return DataRow(cells: [
                    DataCell(Text(med['medicineCode'] ?? '')),
                    DataCell(Text(med['medicineName'] ?? '')),
                    DataCell(Text(med['dose'] ?? '')),
                    DataCell(Text(med['frequency'] ?? '')),
                    DataCell(Text(med['duration'] ?? '')),
                  ]);
                }).toList(),
              ),
            ),

            const SizedBox(height: 12),

            // Tests Table
            Text("Diagnostic Tests",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: Colors.teal[800], fontWeight: FontWeight.bold)),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('Test Code')),
                  DataColumn(label: Text('Test Name')),
                  DataColumn(label: Text('Type')),
                  DataColumn(label: Text('Description')),
                  DataColumn(label: Text('Unit')),
                  DataColumn(label: Text('Normal Range')),
                ],
                rows: tests.map((test) {
                  return DataRow(cells: [
                    DataCell(Text(test['testCode'] ?? '')),
                    DataCell(Text(test['testName'] ?? '')),
                    DataCell(Text(test['testType'] ?? '')),
                    DataCell(Text(test['description'] ?? '')),
                    DataCell(Text(test['unit'] ?? '')),
                    DataCell(Text(test['normalRange'] ?? '')),
                  ]);
                }).toList(),
              ),
            ),

            const SizedBox(height: 16),

            // Download PDF Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text("Download PDF"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                onPressed: () async {
                  final pdfBytes = await _generatePdf();
                  await Printing.sharePdf(
                    bytes: pdfBytes,
                    filename: 'prescription_${patient.patientName}.pdf',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
