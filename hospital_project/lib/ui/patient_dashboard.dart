// import 'package:flutter/material.dart';
// import 'package:hospital_project/ui/TextView.dart';

// class PatientDashboard extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Welcome, Patient!',
//       theme: ThemeData(primarySwatch: Colors.teal),
//       home: HomePage(),
//     );
//   }
// }


// class HomePage extends StatelessWidget {
//   final List<Map<String, dynamic>> modules = [
//     {'title': 'Doctors', 'icon': Icons.local_hospital},
//     {'title': 'Patients', 'icon': Icons.people},
//     {'title': 'Appointments', 'icon': Icons.calendar_today},
//     {'title': 'Medicines', 'icon': Icons.medical_services},
//     {'title': 'Departments', 'icon': Icons.apartment},
//     {'title': 'Billing', 'icon': Icons.payment},
//     {'title': 'Reports', 'icon': Icons.insert_chart},
//     {'title': 'Settings', 'icon': Icons.settings},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("🏥 HMS Dashboard"),
//         actions: [IconButton(icon: Icon(Icons.account_circle), onPressed: () {})],
//       ),
//       drawer: Drawer(
//         child: ListView(
//           padding: EdgeInsets.zero,
//           children: [
//             DrawerHeader(
//               child: Text("Hospital Menu", style: TextStyle(color: Colors.white, fontSize: 24)),
//               decoration: BoxDecoration(color: Colors.teal),
//             ),
//             ...modules.map((module) => ListTile(
//                   leading: Icon(module['icon']),
//                   title: Text(module['title']),
//                   onTap: () {},
//                 )),
//           ],
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextView(
//               text: "Welcome to Hospital Management System",
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//               color: Colors.teal,
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 20),
//             Expanded(
//               child: GridView.count(
//                 crossAxisCount: 2,
//                 children: modules
//                     .map(
//                       (module) => Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                         child: InkWell(
//                           onTap: () {},
//                           child: Center(
//                             child: Column(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Icon(module['icon'], size: 50, color: Colors.teal),
//                                 SizedBox(height: 10),
//                                 Text(module['title'], style: TextStyle(fontSize: 16)),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     )
//                   .toList(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:hospital_project/ui/AppointmentPage.dart';
import 'package:hospital_project/ui/DepartmentPage%20.dart';
import 'package:hospital_project/ui/DoctorPage%20.dart';
import 'package:hospital_project/ui/MedicineModulePage.dart';
import 'package:hospital_project/ui/PatientPage.dart';
import 'package:hospital_project/ui/PrescriptionListPage.dart';
import 'package:hospital_project/ui/TextView.dart';


class PatientDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Welcome, Patient!',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  
  final List<Map<String, dynamic>> modules = [
    {'title': 'Doctors', 'icon': Icons.local_hospital, 'route': '/doctor'},
    {'title': 'Patients', 'icon': Icons.people, 'route': '/patient'},
    {'title': 'Appointments', 'icon': Icons.calendar_today, 'route': '/appointment'},
    {'title': 'Medicines', 'icon': Icons.medical_services, 'route': '/medicines'},
    {'title': 'Departments', 'icon': Icons.apartment,  'route': '/department'}, 
    {'title': 'Billing', 'icon': Icons.payment},
    {'title': 'Reports', 'icon': Icons.insert_chart},
    {'title': 'Settings', 'icon': Icons.settings, 'route': '/presList'},
  ];

  void _navigateToPage(BuildContext context, String? route) {
    if (route == '/doctor') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => DoctorPage()));
    } else if (route == '/patient') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => PatientPage()));
    } else if (route == '/appointment') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => AppointmentPage()));
    } else if (route == '/department') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => DepartmentPage()));
    } else if (route == '/medicines') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => PatientMedicineModule(prescriptions: [],)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Page not implemented yet.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("🏥 HMS Dashboard"),
        actions: [IconButton(icon: Icon(Icons.account_circle), onPressed: () {})],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              child: Text("Hospital Menu", style: TextStyle(color: Colors.white, fontSize: 24)),
              decoration: BoxDecoration(color: Colors.teal),
            ),
            ...modules.map(
              (module) => ListTile(
                leading: Icon(module['icon']),
                title: Text(module['title']),
                onTap: () => _navigateToPage(context, module['route']),
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextView(
              text: "Welcome to Hospital Management System",
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                children: modules
                    .map(
                      (module) => Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: InkWell(
                          onTap: () => _navigateToPage(context, module['route']),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(module['icon'], size: 50, color: Colors.teal),
                                SizedBox(height: 10),
                                Text(module['title'], style: TextStyle(fontSize: 16)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
