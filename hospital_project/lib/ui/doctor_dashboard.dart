// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Doctor.dart';
// import 'package:hospital_project/model/Patient.dart';
// import 'package:hospital_project/provider/Appointmentrovider.dart';
// import 'package:hospital_project/ui/PrescriptionPage.dart';
// import 'package:provider/provider.dart';


// // ////provider help code & full card data show:::::
// class DoctorDashboard extends StatefulWidget {
//   @override
//   _DoctorDashboardState createState() => _DoctorDashboardState();
// }

// class _DoctorDashboardState extends State<DoctorDashboard> {
//   @override
//   void initState() {
//     super.initState();
//     final provider = context.read<AppointmentProvider>();
//     Future.wait([
//       provider.fetchApprovedAppointments(),
//       provider.fetchDoctors(),
//       provider.fetchPatients(),
//     ]);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<AppointmentProvider>(context);
//     final appointments = provider.appointments;
//     final doctors = provider.doctors;
//     final patients = provider.patients;

//     if (appointments.isEmpty || doctors.isEmpty || patients.isEmpty) {
//       return Scaffold(
//         appBar: AppBar(title: Text('Recent Appointments')),
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(title: Text('Recent Appointments')),
//       body: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: DataTable(
//           columns: const [
//             DataColumn(label: Text('ID')),
//             DataColumn(label: Text('Code')),
//             DataColumn(label: Text('Patient')),
//             DataColumn(label: Text('Doctor')),
//             DataColumn(label: Text('Department')),
//             DataColumn(label: Text('Status')),
//             DataColumn(label: Text('Medical History')),
//             DataColumn(label: Text('Booking Date')),
//             DataColumn(label: Text('Payment')),
//             DataColumn(label: Text('Actions')),
//           ],
//           rows: appointments.map((app) {
//             // Find full doctor and patient by ID
//             final doctor = doctors.firstWhere(
//                 (d) => d.id == app.doctorId,
//                 orElse: () => Doctor(id: app.doctorId, doctorName: app.doctorName));
//             final patient = patients.firstWhere(
//                 (p) => p.id == app.patientId,
//                 orElse: () => Patient(id: app.patientId, patientName: app.patientName));

//             return DataRow(cells: [
//               DataCell(Text('${app.id ?? ''}')),
//               DataCell(Text('${app.appointmentCode ?? ''}')),
//               DataCell(Text(patient.patientName ?? '')),
//               DataCell(Text(doctor.doctorName ?? '')),
//               DataCell(Text('${app.department ?? ''}')),
//               DataCell(Text(
//                 _statusText(app.status),
//                 style: TextStyle(color: _statusColor(app.status)),
//               )),
//               DataCell(Text('${app.madicleHistry ?? ''}')),
//               DataCell(Text(
//                   '${app.bookingDate?.toLocal().toString().split(' ')[0] ?? ''}')),
//               DataCell(Text('${app.paymentStatus ?? ''}')),
//               DataCell(
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => PrescriptionPage(
//                           doctor: doctor,
//                           patient: patient,
//                           appointment: app,
//                         ),
//                       ),
//                     );
//                   },
//                   child: Text('Prescribe'),
//                 ),
//               ),
//             ]);
//           }).toList(),
//         ),
//       ),
//     );
//   }

//   String _statusText(int? status) {
//     switch (status) {
//       case 1:
//         return 'Approved';
//       case 0:
//         return 'Pending';
//       case -1:
//         return 'Cancelled';
//       default:
//         return 'Unknown';
//     }
//   }

//   Color _statusColor(int? status) {
//     switch (status) {
//       case 1:
//         return Colors.green;
//       case 0:
//         return Colors.orange;
//       case -1:
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }
// }













// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Doctor.dart';
// import 'package:hospital_project/model/Patient.dart';
// import 'package:hospital_project/provider/Appointmentrovider.dart';
// import 'package:hospital_project/ui/PrescriptionPage.dart';
// import 'package:provider/provider.dart';



// ////appointment code refferece::::
// ///colorful table design:::::::
// class DoctorDashboard extends StatefulWidget {
//  _DoctorDashboardState createState() => _DoctorDashboardState();

// }

// class _DoctorDashboardState extends State<DoctorDashboard> {
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() => context.read<AppointmentProvider>().fetchApprovedAppointments());
//   }


//   @override
//   Widget build(BuildContext context) {
//     final appointmentProvider = Provider.of<AppointmentProvider>(context);
//     final appointments = appointmentProvider.appointments;
    
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Recent Appointments'),
//         backgroundColor: Colors.teal,
//       ),
//       body: appointments.isEmpty
//           ? const Center(child: CircularProgressIndicator())
//           : SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: DataTableTheme(
//                 data: DataTableThemeData(
//                   headingRowColor: MaterialStateProperty.all(Colors.teal.shade100),
//                   headingTextStyle: const TextStyle(fontWeight: FontWeight.bold),
//                   dataRowColor: MaterialStateProperty.resolveWith<Color?>(
//                     (Set<MaterialState> states) {
//                       if (states.contains(MaterialState.selected)) {
//                         return Colors.teal.shade50;
//                       }
//                       return Colors.grey.shade100;
//                     },
//                   ),
//                   dataTextStyle: const TextStyle(color: Colors.black87),
//                   dividerThickness: 1.0,
//                 ),
//                 child: DataTable(
//                   columnSpacing: 20,
//                   headingRowHeight: 50,
//                   dataRowHeight: 60,
//                   columns: const [
//                     DataColumn(label: Text('ID')),
//                     DataColumn(label: Text('Code')),
//                     DataColumn(label: Text('Patient')),
//                     DataColumn(label: Text('Doctor')),
//                     DataColumn(label: Text('Department')),
//                     DataColumn(label: Text('Status')),
//                     DataColumn(label: Text('Medical History')),
//                     DataColumn(label: Text('Booking Date')),
//                     DataColumn(label: Text('Payment')),
//                     DataColumn(label: Text('Actions')),
//                   ],
//                   rows: List.generate(appointments.length, (index) {
//                       final app = appointments[index];
//                       Doctor doctor = Doctor(id: app.doctorId, doctorCode: app.doctorCode, doctorName: app.doctorName);
//                       Patient patient = Patient(id: app.patientId, patientCode: app.patientCode, patientName: app.patientName);
//                     return DataRow(
//                       color: MaterialStateColor.resolveWith((states) {
//                         return index % 2 == 0 ? Colors.white : Colors.grey.shade200;
//                       }),
//                       cells: [
//                         DataCell(Text('${app.id ?? ''}')),
//                         DataCell(Text('${app.appointmentCode ?? ''}')),
//                         DataCell(Text('${app.patientName ?? ''}')),
//                         DataCell(Text('${app.doctorName ?? ''}')),
//                         DataCell(Text('${app.department ?? ''}')),
//                         DataCell(
//                           Text(
//                             _statusText(app.status),
//                             style: TextStyle(
//                               color: _statusColor(app.status),
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                         DataCell(Text('${app.madicleHistry ?? ''}')),
//                         DataCell(Text('${app.bookingDate?.toLocal().toString().split(" ")[0] ?? ''}')),
//                         DataCell(Text('${app.paymentStatus ?? ''}')),
//                         DataCell(         
//                             ElevatedButton(
//                                   onPressed: () {                               
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (_) => PrescriptionPage(
//                                             doctor: doctor,
//                                             patient: patient,
//                                             appointment: app,
//                                           ),
//                                         ),
//                                       );                               
//                                   },
//                                   child: const Text('Prescribe'),
//                             )


//                         ),
//                       ],
//                     );
//                   }),
//                 ),
//               ),
//             ),
//     );
//   }

//   String _statusText(int? status) {
//     switch (status) {
//       case 1:
//         return "Approved";
//       case 0:
//         return "Pending";
//       case -1:
//         return "Cancelled";
//       default:
//         return "Unknown";
//     }
//   }

//   Color _statusColor(int? status) {
//     switch (status) {
//       case 1:
//         return Colors.green;
//       case 0:
//         return Colors.orange;
//       case -1:
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }
// }




import 'package:flutter/material.dart';
import 'package:hospital_project/model/Doctor.dart';
import 'package:hospital_project/model/Patient.dart';
import 'package:hospital_project/provider/Appointmentrovider.dart';
import 'package:hospital_project/ui/PrescriptionPage.dart';
import 'package:provider/provider.dart';

class DoctorDashboard extends StatefulWidget {
  @override
  _DoctorDashboardState createState() => _DoctorDashboardState();
}

class _DoctorDashboardState extends State<DoctorDashboard> {
  @override
  void initState() {
    super.initState();
    final provider = context.read<AppointmentProvider>();
    Future.wait([
      provider.fetchApprovedAppointments(),
      provider.fetchDoctors(),
      provider.fetchPatients(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppointmentProvider>(context);
    final appointments = provider.appointments;
    final doctors = provider.doctors;
    final patients = provider.patients;

    if (appointments.isEmpty || doctors.isEmpty || patients.isEmpty) {
      return Scaffold(
        appBar: _buildAppBar(),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor:
              MaterialStateColor.resolveWith((states) => Colors.teal.shade100),
          dataRowColor: MaterialStateColor.resolveWith(
              (states) => Colors.teal.shade50.withOpacity(0.5)),
          columns: const [
            DataColumn(label: Text('ID')),
            DataColumn(label: Text('Code')),
            DataColumn(label: Text('Patient')),
            DataColumn(label: Text('Doctor')),
            DataColumn(label: Text('Department')),
            DataColumn(label: Text('Status')),
            DataColumn(label: Text('Medical History')),
            DataColumn(label: Text('Booking Date')),
            DataColumn(label: Text('Payment')),
            DataColumn(label: Text('Actions')),
          ],
          rows: appointments.map((app) {
            final doctor = doctors.firstWhere(
                (d) => d.id == app.doctorId,
                orElse: () => Doctor(id: app.doctorId, doctorName: app.doctorName));
            final patient = patients.firstWhere(
                (p) => p.id == app.patientId,
                orElse: () => Patient(id: app.patientId, patientName: app.patientName));

            return DataRow(cells: [
              DataCell(Text('${app.id ?? ''}')),
              DataCell(Text('${app.appointmentCode ?? ''}')),
              DataCell(Text(patient.patientName ?? '')),
              DataCell(Text(doctor.doctorName ?? '')),
              DataCell(Text('${app.department ?? ''}')),
              DataCell(Text(
                _statusText(app.status),
                style: TextStyle(color: _statusColor(app.status)),
              )),
              DataCell(Text('${app.madicleHistry ?? ''}')),
              DataCell(Text(
                  '${app.bookingDate?.toLocal().toString().split(' ')[0] ?? ''}')),
              DataCell(Text('${app.paymentStatus ?? ''}')),
              DataCell(
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 173, 170, 182)),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PrescriptionPage(
                          doctor: doctor,
                          patient: patient,
                          appointment: app,
                        ),
                      ),
                    );
                  },
                  child: Text('Prescribe'),
                ),
              ),
            ]);
          }).toList(),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: Text(
        'Doctor Dashboard',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [Colors.teal, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
        ),
      ),
      centerTitle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      actions: [
        IconButton(icon: Icon(Icons.notifications, size: 28), onPressed: () {}),
        IconButton(icon: Icon(Icons.account_circle, size: 28), onPressed: () {}),
      ],
    );
  }

  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      selectedItemColor: Colors.teal,
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.teal.shade50,
      items: const [
        BottomNavigationBarItem(
            icon: Icon(Icons.dashboard), label: 'Dashboard'),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Patients'),
        BottomNavigationBarItem(icon: Icon(Icons.medical_services), label: 'Appointments'),
        BottomNavigationBarItem(icon: Icon(Icons.receipt), label: 'Prescriptions'),
      ],
      currentIndex: 0,
      onTap: (index) {
        // Navigation logic for bottom bar
      },
    );
  }

  String _statusText(int? status) {
    switch (status) {
      case 1:
        return 'Approved';
      case 0:
        return 'Pending';
      case -1:
        return 'Cancelled';
      default:
        return 'Unknown';
    }
  }

  Color _statusColor(int? status) {
    switch (status) {
      case 1:
        return Colors.green;
      case 0:
        return Colors.orange;
      case -1:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
