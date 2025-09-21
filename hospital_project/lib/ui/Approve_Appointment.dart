// //////appointment data show and approved & cancell
// import 'package:flutter/material.dart';
// import 'package:hospital_project/provider/Appointmentrovider.dart';
// import 'package:provider/provider.dart';

// class ApproveAppointment extends StatefulWidget {
//   const ApproveAppointment({super.key});

//   @override
//   _ApproveAppointmentState createState() => _ApproveAppointmentState();
// }

// class _ApproveAppointmentState extends State<ApproveAppointment> {
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() => context.read<AppointmentProvider>().fetchAppointments());
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Appointment List')),
//       body: Consumer<AppointmentProvider>(
//         builder: (context, appointmentProvider, child) {
//           if (appointmentProvider.appointments.isEmpty) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           return ListView.builder(
//             itemCount: appointmentProvider.appointments.length,
//             itemBuilder: (context, index) {
//               final a = appointmentProvider.appointments[index];

//               String statusText;
//               Color statusColor;

//               switch (a.status) {
//                 case 1:
//                   statusText = 'Approved';
//                   statusColor = Colors.green;
//                   break;
//                 case 2:
//                   statusText = 'Canceled';
//                   statusColor = Colors.red;
//                   break;
//                 default:
//                   statusText = 'Pending';
//                   statusColor = Colors.orange;
//               }

//               bool buttonsDisabled = a.status == 1 || a.status == 2;

//               return Card(
//                 margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//                 child: ListTile(
//                   title: Text('Code: ${a.appointmentCode ?? ''}'),
//                   subtitle: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text('Patient: ${a.patientName ?? ''}'),
//                       Text('Doctor: ${a.doctorName ?? ''}'),
//                       Text('Department: ${a.department ?? ''}'),
//                       Text('Date: ${a.date?.toString().split('T').first ?? ''}'),
//                       SizedBox(height: 6),
//                       Row(
//                         children: [
//                           Text(
//                             'Status: ',
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                           Text(
//                             statusText,
//                             style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   trailing: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       ElevatedButton(
//                         onPressed: buttonsDisabled
//                             ? null
//                             : () async {
//                                 await appointmentProvider.updateAppointmentStatus(a.id!, 1);
//                               },
//                         style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
//                         child: Text('Approve'),
//                       ),
//                       SizedBox(width: 8),
//                       ElevatedButton(
//                         onPressed: buttonsDisabled
//                             ? null
//                             : () async {
//                                 await appointmentProvider.updateAppointmentStatus(a.id!, 2);
//                               },
//                         style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//                         child: Text('Cancel'),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:hospital_project/provider/Appointmentrovider.dart';
import 'package:provider/provider.dart';

class ApproveAppointment extends StatefulWidget {
  const ApproveAppointment({super.key});

  @override
  _ApproveAppointmentState createState() => _ApproveAppointmentState();
}

class _ApproveAppointmentState extends State<ApproveAppointment> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<AppointmentProvider>().fetchAppointments());
  }

  Widget buildAppointmentCard(a, AppointmentProvider provider) {
    String statusText;
    Color statusColor;

    switch (a.status) {
      case 1:
        statusText = 'Approved';
        statusColor = Colors.green;
        break;
      case 2:
        statusText = 'Canceled';
        statusColor = Colors.red;
        break;
      default:
        statusText = 'Pending';
        statusColor = Colors.orange;
    }

    bool buttonsDisabled = a.status == 1 || a.status == 2;

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 6,
      shadowColor: statusColor.withOpacity(0.5),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Appointment Code: ${a.appointmentCode ?? ''}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: 6),
            Text('Patient: ${a.patientName ?? ''}', style: TextStyle(fontSize: 14)),
            Text('Doctor: ${a.doctorName ?? ''}', style: TextStyle(fontSize: 14)),
            Text('Department: ${a.department ?? ''}', style: TextStyle(fontSize: 14)),
            Text('Date: ${a.date?.toString().split('T').first ?? ''}', style: TextStyle(fontSize: 14)),
            SizedBox(height: 6),
            Row(
              children: [
                Text('Status: ', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(statusText, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: buttonsDisabled
                        ? null
                        : () async {
                            await provider.updateAppointmentStatus(a.id!, 1);
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text('Approve'),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: buttonsDisabled
                        ? null
                        : () async {
                            await provider.updateAppointmentStatus(a.id!, 2);
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text('Cancel'),
                  ),
                ),
              ],
            )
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
        title: Text('📋 Approve Appointments', style: TextStyle(fontWeight: FontWeight.bold)),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.teal, Colors.greenAccent]),
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.refresh)),
        ],
      ),
      body: Consumer<AppointmentProvider>(
        builder: (context, appointmentProvider, child) {
          if (appointmentProvider.appointments.isEmpty) {
            return Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 12),
            itemCount: appointmentProvider.appointments.length,
            itemBuilder: (context, index) {
              final a = appointmentProvider.appointments[index];
              return buildAppointmentCard(a, appointmentProvider);
            },
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.teal,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Patients'),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'Appointments'),
        ],
        currentIndex: 2,
        onTap: (index) {
          // Navigation logic for bottom nav
        },
      ),
    );
  }
}
