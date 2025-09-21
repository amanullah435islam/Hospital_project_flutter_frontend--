// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Prescription.dart';


// import 'package:flutter/material.dart';

// class Medicine {
//   final String medicineName;
//   final String dose;
//   final String medicineCode;
//   final String frequency;
//   final String duration;

//   Medicine({
//     required this.medicineName,
//     required this.dose,
//     required this.medicineCode,
//     required this.frequency,
//     required this.duration,
//   });
// }

// class Prescriptionx {
//   final int id;
//   final int patientId;
//   final String patientName;
//   final String? doctorName;
//   final int? appointmentId;
//   final List<Medicine> items;
//   final String date;


//   Prescriptionx({
//     required this.id,
//     required this.patientId,
//     required this.patientName,
//     this.doctorName,
//     this.appointmentId,
//     required this.items,
//     required this.date,
//   });
// }

// class PrescriptionListPage extends StatelessWidget {
//   PrescriptionListPage({super.key});

//   // 🔹 Dummy Data
//   final List<Prescriptionx> prescriptions = [
//    Prescriptionx(
//       id: 1,
//       patientId: 101,
//       patientName: 'Babu',
//       doctorName: "Dr. Rarim",
//       date: "2025-08-14",
//       appointmentId: 1001,
//       items: [
//         Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P001', frequency: '2x/day', duration: '5 days'),
//         Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A001', frequency: '1x/day', duration: '7 days'),
//         Medicine(medicineName: 'Seclo', dose: '250mg', medicineCode: 'B001', frequency: '3x/day', duration: '5 days'),
//       ],
//     ),
//    Prescriptionx(
//       id: 2,
//       patientId: 102,
//       patientName: 'Imtiaz',
//       doctorName: "Dr. B",
//       date: "2025-02-14",
//       appointmentId: 1002,
//       items: [
//         Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P002', frequency: '2x/day', duration: '5 days'),
//         Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A002', frequency: '3x/day', duration: '7 days'),
//       ],
//     ),
//     Prescriptionx(
//       id: 3,
//       patientId: 103,
//       patientName: 'Aman',
//       doctorName: 'Dr. Mamun',
//       appointmentId: 1003,
//       items: [
//         Medicine(medicineName: 'Ibuprofen', dose: '400mg', medicineCode: 'I003', frequency: '2x/day', duration: '3 days'),
//       ],
//       date:"2025-02-02",
//     ),
//    Prescriptionx(
//       id: 4,
//       patientId: 104,
//       patientName: 'Asma',
//       doctorName: "Dr. Sayma",
//       date: "2025-07-20",
//       appointmentId: 1004,
//       items: [
//         Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P004', frequency: '2x/day', duration: '5 days'),
//         Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A004', frequency: '3x/day', duration: '7 days'),
//         Medicine(medicineName: 'Napa', dose: '250mg', medicineCode: 'X004', frequency: '1x/day', duration: '4 days'),
//       ],
//     ),
//    Prescriptionx(
//       id: 5,
//       patientId: 105,
//       patientName: 'Imran',
//       doctorName: "Dr. X",
//       date: "2025-06-14",
//       appointmentId: 1005,
//       items: [
//         Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P005', frequency: '2x/day', duration: '5 days'),
//         Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A005', frequency: '3x/day', duration: '7 days'),
//       ],
//     ),
//    Prescriptionx(
//       id: 6,
//       patientId: 106,
//       patientName: 'Tajul',
//       doctorName: "Dr. Maruf",
//       date: "2025-08-10",
//       appointmentId: 1006,
//       items: [
//         Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P006', frequency: '2x/day', duration: '5 days'),
//         Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A006', frequency: '3x/day', duration: '7 days'),
//         Medicine(medicineName: 'Napa', dose: '250mg', medicineCode: 'N006', frequency: '3x/day', duration: '10 days'),
//         Medicine(medicineName: 'Alatrol', dose: '250mg', medicineCode: 'A006', frequency: '3x/day', duration: '3 days'),
//         Medicine(medicineName: 'Seclo', dose: '250mg', medicineCode: 'S006', frequency: '3x/day', duration: '7 days'),
//       ],
//     ),
//    Prescriptionx(
//       id: 7,
//       patientId: 107,
//       patientName: 'Mehedi',
//       doctorName: "Dr. Saimon",
//       date: "2025-05-14",
//       appointmentId: 1007,
//       items: [
//         Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P007', frequency: '2x/day', duration: '5 days'),
//         Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A007', frequency: '3x/day', duration: '7 days'),
//       ],
//     ),
//    Prescriptionx(
//       id: 8,
//       patientId: 108,
//       patientName: 'Meharab',
//       doctorName: "Dr. Ayas",
//       date: "2025-08-01",
//       appointmentId: 1008,
//       items: [
//         Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P008', frequency: '2x/day', duration: '5 days'),
//         Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A008', frequency: '3x/day', duration: '7 days'),
//       ],
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Prescription List")),
//       body: ListView.builder(
//         itemCount: prescriptions.length,
//         itemBuilder: (context, index) {
//           final prescription = prescriptions[index];
//           return Card(
//             margin: const EdgeInsets.all(10),
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             elevation: 4,
//             child: ExpansionTile(
//               title: Text(
//                 "Doctor: ${prescription.doctorName}",
//                 style: const TextStyle(fontWeight: FontWeight.bold),
//               ),
//               subtitle: Text("Date: ${prescription.date}"),
//               children: prescription.items.map((med) {
//                 return ListTile(
//                   leading: const Icon(Icons.medication, color: Colors.blue),
//                   title: Text(med.medicineName),
//                   subtitle: Text(
//                       "Dose: ${med.dose}\nFrequency: ${med.frequency}\nDuration: ${med.duration}"),
//                   trailing: Text(med.medicineCode),
//                 );
//               }).toList(),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class Medicine {
  final String medicineName;
  final String dose;
  final String medicineCode;
  final String frequency;
  final String duration;

  Medicine({
    required this.medicineName,
    required this.dose,
    required this.medicineCode,
    required this.frequency,
    required this.duration,
  });
}

class Prescriptionx {
  final int id;
  final int patientId;
  final String patientName;
  final String? doctorName;
  final int? appointmentId;
  final List<Medicine> items;
  final String date;

  Prescriptionx({
    required this.id,
    required this.patientId,
    required this.patientName,
    this.doctorName,
    this.appointmentId,
    required this.items,
    required this.date,
  });
}

class PrescriptionListPage extends StatefulWidget {
  const PrescriptionListPage({super.key});

  @override
  State<PrescriptionListPage> createState() => _PrescriptionListPageState();
}

class _PrescriptionListPageState extends State<PrescriptionListPage> {
  int _selectedIndex = 0;

  final List<Prescriptionx> prescriptions = [
    Prescriptionx(
      id: 1,
      patientId: 101,
      patientName: 'Babu',
      doctorName: "Dr. Rarim",
      date: "2025-08-14",
      appointmentId: 1001,
      items: [
        Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P001', frequency: '2x/day', duration: '5 days'),
        Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A001', frequency: '1x/day', duration: '7 days'),
        Medicine(medicineName: 'Seclo', dose: '250mg', medicineCode: 'B001', frequency: '3x/day', duration: '5 days'),
      ],
    ),
    Prescriptionx(
      id: 2,
      patientId: 102,
      patientName: 'Imtiaz',
      doctorName: "Dr. B",
      date: "2025-02-14",
      appointmentId: 1002,
      items: [
        Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P002', frequency: '2x/day', duration: '5 days'),
        Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A002', frequency: '3x/day', duration: '7 days'),
      ],
    ),
    Prescriptionx(
      id: 3,
      patientId: 103,
      patientName: 'Aman',
      doctorName: 'Dr. Mamun',
      appointmentId: 1003,
      items: [
        Medicine(medicineName: 'Ibuprofen', dose: '400mg', medicineCode: 'I003', frequency: '2x/day', duration: '3 days'),
      ],
      date: "2025-02-02",
    ),
     Prescriptionx(
      id: 4,
      patientId: 104,
      patientName: 'Asma',
      doctorName: "Dr. Sayma",
      date: "2025-07-20",
      appointmentId: 1004,
      items: [
        Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P004', frequency: '2x/day', duration: '5 days'),
        Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A004', frequency: '3x/day', duration: '7 days'),
        Medicine(medicineName: 'Napa', dose: '250mg', medicineCode: 'X004', frequency: '1x/day', duration: '4 days'),
      ],
    ),
   Prescriptionx(
      id: 5,
      patientId: 105,
      patientName: 'Imran',
      doctorName: "Dr. X",
      date: "2025-06-14",
      appointmentId: 1005,
      items: [
        Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P005', frequency: '2x/day', duration: '5 days'),
        Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A005', frequency: '3x/day', duration: '7 days'),
      ],
    ),
   Prescriptionx(
      id: 6,
      patientId: 106,
      patientName: 'Tajul',
      doctorName: "Dr. Maruf",
      date: "2025-08-10",
      appointmentId: 1006,
      items: [
        Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P006', frequency: '2x/day', duration: '5 days'),
        Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A006', frequency: '3x/day', duration: '7 days'),
        Medicine(medicineName: 'Napa', dose: '250mg', medicineCode: 'N006', frequency: '3x/day', duration: '10 days'),
        Medicine(medicineName: 'Alatrol', dose: '250mg', medicineCode: 'A006', frequency: '3x/day', duration: '3 days'),
        Medicine(medicineName: 'Seclo', dose: '250mg', medicineCode: 'S006', frequency: '3x/day', duration: '7 days'),
      ],
    ),
   Prescriptionx(
      id: 7,
      patientId: 107,
      patientName: 'Mehedi',
      doctorName: "Dr. Saimon",
      date: "2025-05-14",
      appointmentId: 1007,
      items: [
        Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P007', frequency: '2x/day', duration: '5 days'),
        Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A007', frequency: '3x/day', duration: '7 days'),
      ],
    ),
   Prescriptionx(
      id: 8,
      patientId: 108,
      patientName: 'Meharab',
      doctorName: "Dr. Ayas",
      date: "2025-08-01",
      appointmentId: 1008,
      items: [
        Medicine(medicineName: 'Paracetamol', dose: '500mg', medicineCode: 'P008', frequency: '2x/day', duration: '5 days'),
        Medicine(medicineName: 'Amoxicillin', dose: '250mg', medicineCode: 'A008', frequency: '3x/day', duration: '7 days'),
      ],
    ),
  ];

  void _onNavTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // এখানে তুমি navigation logic বসাতে পারো
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Prescription List"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        itemCount: prescriptions.length,
        itemBuilder: (context, index) {
          final p = prescriptions[index];
          return Card(
            color: Colors.purple.shade50,
            margin: const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 5,
            child: ExpansionTile(
              leading: const Icon(Icons.description, color: Colors.deepPurple),
              title: Text(
                "Doctor: ${p.doctorName}",
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple),
              ),
              subtitle: Text("Date: ${p.date}"),
              childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: [
                Text("Prescription ID: ${p.id}"),
                Text("Patient ID: ${p.patientId}"),
                Text("Patient Name: ${p.patientName}"),
                Text("Appointment ID: ${p.appointmentId ?? 'N/A'}"),
                const SizedBox(height: 8),
                const Text(
                  "Medicines:",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                const Divider(),
                ...p.items.map((med) {
                  return ListTile(
                    leading: const Icon(Icons.medication, color: Colors.blue),
                    title: Text(med.medicineName, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text("Dose: ${med.dose}\nFrequency: ${med.frequency}\nDuration: ${med.duration}"),
                    trailing: Text(med.medicineCode, style: const TextStyle(fontWeight: FontWeight.bold)),
                  );
                }).toList(),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTapped,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        backgroundColor: Colors.deepPurple,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Prescriptions"),
          BottomNavigationBarItem(icon: Icon(Icons.local_hospital), label: "Doctors"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

