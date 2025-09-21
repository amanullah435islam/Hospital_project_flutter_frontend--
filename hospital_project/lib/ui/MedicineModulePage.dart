// import 'package:flutter/material.dart';
//  ////using dummy data::::::
// class MedicineModulePage extends StatelessWidget {
//   // Dummy data for prescribed medicines
//   final List<Map<String, String>> medicines = [
//     {
//       'name': 'Paracetamol',
//       'dose': '500mg',
//       'frequency': '2 times/day',
//       'duration': '5 days',
//       'instructions': 'After food',
//     },
//     {
//       'name': 'Amoxicillin',
//       'dose': '250mg',
//       'frequency': '3 times/day',
//       'duration': '7 days',
//       'instructions': 'Before food',
//     },
//     {
//       'name': 'Vitamin C',
//       'dose': '1000mg',
//       'frequency': '1 time/day',
//       'duration': '10 days',
//       'instructions': 'Morning',
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final isMobile = MediaQuery.of(context).size.width < 600;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Prescribed Medicines'),
//         backgroundColor: Colors.teal,
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(isMobile ? 8 : 16),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Title
//               Text(
//                 'Your Medicines',
//                 style: TextStyle(
//                   fontSize: isMobile ? 20 : 24,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.teal[800],
//                 ),
//               ),
//               const SizedBox(height: 12),

//               // Medicine Cards
//               ...medicines.map((med) {
//                 return Card(
//                   color: Colors.teal[50],
//                   shadowColor: Colors.teal[200],
//                   elevation: 4,
//                   margin: const EdgeInsets.symmetric(vertical: 6),
//                   child: Padding(
//                     padding: EdgeInsets.all(isMobile ? 8 : 12),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           med['name'] ?? '',
//                           style: TextStyle(
//                             fontSize: isMobile ? 18 : 20,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.teal[900],
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text('Dose: ${med['dose'] ?? ''}'),
//                         Text('Frequency: ${med['frequency'] ?? ''}'),
//                         Text('Duration: ${med['duration'] ?? ''}'),
//                         Text('Instructions: ${med['instructions'] ?? ''}'),
//                       ],
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:hospital_project/model/Doctor.dart';
import 'package:hospital_project/model/Patient.dart';
import 'package:hospital_project/model/Appointment.dart';

class PatientMedicineModule extends StatelessWidget {
  final List<Map<String, dynamic>> prescriptions; // Prescription list

  const PatientMedicineModule({Key? key, required this.prescriptions}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Medicines"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 8 : 16),
        child: Column(
          children: prescriptions.map((prescription) {
            final appointment = prescription['appointment'] as Appointment;
            final doctor = prescription['doctor'] as Doctor;
            final medicines = prescription['medicines'] as List<Map<String, dynamic>>;

            return Card(
              color: Colors.blue.shade50,
              margin: EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: EdgeInsets.all(isMobile ? 8 : 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Doctor Info
                    Text("Prescribed by: Dr. ${doctor.doctorName}",
                        style: TextStyle(
                            fontSize: isMobile ? 14 : 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade900)),

                    SizedBox(height: 4),
                    Text("Appointment Code: ${appointment.appointmentCode}",
                        style: TextStyle(fontSize: isMobile ? 12 : 14)),

                    SizedBox(height: 8),
                    Text("Medicines:",
                        style: TextStyle(
                            fontSize: isMobile ? 14 : 16, fontWeight: FontWeight.bold, color: Colors.green.shade800)),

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
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}




// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Doctor.dart';
// import 'package:hospital_project/model/Patient.dart';
// import 'package:hospital_project/model/Appointment.dart';

// class PatientMedicineModule extends StatelessWidget {
//   final List<Map<String, dynamic>> prescriptions;

//   const PatientMedicineModule({Key? key, required this.prescriptions}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Patient Medicines'),
//       ),
//       body: ListView.builder(
//         itemCount: prescriptions.length,
//         itemBuilder: (context, index) {
//           final prescription = prescriptions[index];
//           final Appointment appointment = prescription['appointment'];
//           final Doctor doctor = prescription['doctor'];
//           final List<Map<String, dynamic>> medicines = prescription['medicines'];

//           return Card(
//             margin: const EdgeInsets.all(8),
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text('Appointment Code: ${appointment.appointmentCode}', style: const TextStyle(fontWeight: FontWeight.bold)),
//                   Text('Doctor: ${doctor.doctorName}'),
//                   const SizedBox(height: 8),
//                   Text('Medicines:', style: const TextStyle(fontWeight: FontWeight.bold)),
//                   ...medicines.map((med) => Text('- ${med['medicineName']} (${med['dose']}, ${med['frequency']}, ${med['duration']})')).toList(),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
