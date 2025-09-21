// import 'package:flutter/material.dart';
// import 'package:hospital_project/ui/login_page.dart';
// import 'package:hospital_project/ui/register_page.dart';


// class DashboardPage extends StatelessWidget {
//   final List<Map<String, dynamic>> stats = [
//     {'icon': Icons.local_hospital, 'count': 124, 'label': 'Patients Today'},
//     {'icon': Icons.person, 'count': 28, 'label': 'Doctors Available'},
//     {'icon': Icons.calendar_today, 'count': 15, 'label': 'Today\'s Appointments'},
//     {'icon': Icons.emergency_share, 'count': 4, 'label': 'Emergency Cases'},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('🏥 Hospital Management System'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               // Header
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     '📊 Dashboard',
//                     style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                   ),
//                   Row(
//                     children: [
//                       Icon(Icons.warning_amber, color: Colors.red),
//                       SizedBox(width: 6),
//                       Text('Emergency Status: ', style: TextStyle(fontSize: 16)),
//                       Text('Normal', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
//                     ],
//                   ),
//                 ],
//               ),
//               SizedBox(height: 20),

//               // Dashboard Cards
//               GridView.builder(
//                 shrinkWrap: true,
//                 itemCount: stats.length,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   mainAxisSpacing: 12,
//                   crossAxisSpacing: 12,
//                   childAspectRatio: 1.1,
//                 ),
//                 itemBuilder: (context, index) {
//                   final item = stats[index];
//                   return Card(
//                     elevation: 4,
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(item['icon'], size: 40, color: Colors.teal),
//                           SizedBox(height: 10),
//                           Text('${item['count']}', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//                           SizedBox(height: 5),
//                           Text(item['label'], textAlign: TextAlign.center),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),

//               SizedBox(height: 30),

//               // Info Box
//               Container(
//                 padding: EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.teal.shade50,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(Icons.info_outline, color: Colors.teal),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: Text(
//                         'This dashboard provides real-time hospital stats including patients, doctors, and emergency cases.',
//                         style: TextStyle(fontSize: 14),
//                       ),
//                     ),
//                   ],
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  final List<Map<String, dynamic>> stats = [
    {'icon': Icons.local_hospital, 'count': 124, 'label': 'Patients Today', 'color': Colors.teal},
    {'icon': Icons.person, 'count': 28, 'label': 'Doctors Available', 'color': Colors.deepPurple},
    {'icon': Icons.calendar_today, 'count': 15, 'label': 'Today\'s Appointments', 'color': Colors.orange},
    {'icon': Icons.emergency, 'count': 4, 'label': 'Emergency Cases', 'color': Colors.redAccent},
  ];

  final List<Map<String, dynamic>> dummyPatients = [
    {'name': 'Aman', 'age': 34, 'gender': 'Male'},
    {'name': 'Imtiaz', 'age': 28, 'gender': 'Male'},
    {'name': 'Asma', 'age': 40, 'gender': 'Female'},
    {'name': 'Tajul', 'age': 40, 'gender': 'Male'},
  ];

  final List<Map<String, dynamic>> dummyDoctors = [
    {'name': 'Dr. Mamun', 'specialty': 'Cardiology'},
    {'name': 'Dr. X', 'specialty': 'Neurology'},
  ];

  final List<Map<String, dynamic>> dummyAppointments = [
    {'patient': 'Aman', 'doctor': 'Dr. Mamun', 'date': '2025-08-16'},
    {'patient': 'Imtiaz', 'doctor': 'Dr. X', 'date': '2025-08-16'},
  ];

  final List<Map<String, dynamic>> dummyPrescriptions = [
    {'patient': 'Aman', 'medicine': 'Paracetamol', 'dose': '500mg'},
    {'patient': 'Imtiaz', 'medicine': 'Ibuprofen', 'dose': '200mg'},
  ];

  Widget buildCard(Map<String, dynamic> item) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [item['color'].withOpacity(0.7), item['color']],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: item['color'].withOpacity(0.4),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(item['icon'], size: 30, color: item['color']),
          ),
          SizedBox(height: 12),
          Text(
            '${item['count']}',
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 6),
          Text(
            item['label'],
            style: TextStyle(color: Colors.white, fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget buildTable(String title, List<Map<String, dynamic>> data) {
    final headers = data.isNotEmpty ? data.first.keys.toList() : [];

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.symmetric(vertical: 12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                  ),
                  child: Text("+ Add"),
                ),
              ],
            ),
            SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: headers.map((h) => DataColumn(label: Text(h, style: TextStyle(fontWeight: FontWeight.bold)))).toList(),
                rows: data.map((row) {
                  return DataRow(
                    cells: headers.map((key) => DataCell(Text('${row[key]}'))).toList(),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text('🏥 Hospital Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Stats cards
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
              physics: NeverScrollableScrollPhysics(),
              children: stats.map((item) => buildCard(item)).toList(),
            ),

            SizedBox(height: 20),

            // Dummy tables
            buildTable("Patients", dummyPatients),
            buildTable("Doctors", dummyDoctors),
            buildTable("Appointments", dummyAppointments),
            buildTable("Prescriptions", dummyPrescriptions),
          ],
        ),
      ),
    );
  }
}
