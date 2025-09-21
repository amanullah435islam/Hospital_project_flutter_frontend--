import 'package:flutter/material.dart';
import 'package:hospital_project/provider/PatientProvider.dart';
import 'package:provider/provider.dart';

class PatientPage extends StatefulWidget {
  const PatientPage({super.key});

  @override
  _PatientPageState createState() => _PatientPageState();
}

class _PatientPageState extends State<PatientPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<PatientProvider>().fetchPatients());
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(title: Text('Patient List')),
  //     body: Consumer<PatientProvider>(
  //       builder: (context, patientProvider, child) {
  //         if (patientProvider.isLoading) {
  //           return Center(child: CircularProgressIndicator());
  //         }

  //         if (patientProvider.patients.isEmpty) {
  //           return Center(child: Text('No patients found.'));
  //         }

  //         return ListView.builder(
  //           itemCount: patientProvider.patients.length,
  //           itemBuilder: (context, index) {
  //             final patient = patientProvider.patients[index];
  //             return Card(
  //               elevation: 4,
  //               shape: RoundedRectangleBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //               ),
  //               margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  //               child: Padding(
  //                 padding: const EdgeInsets.all(16.0),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     Text(
  //                       'Patient Code: ${patient.patientCode}',
  //                       style: TextStyle(
  //                         fontSize: 18,
  //                         fontWeight: FontWeight.bold,
  //                         color: Colors.black87,
  //                       ),
  //                     ),
  //                     SizedBox(height: 8),
  //                     Text(
  //                       'Patient Name: ${patient.patientName}',
  //                       style: TextStyle(
  //                         fontSize: 16,
  //                         fontWeight: FontWeight.bold,
  //                         color: Colors.black87,
  //                       ),
  //                     ),
  //                     SizedBox(height: 8),
  //                     Text(
  //                       'Gender: ${patient.gender}',
  //                       style: TextStyle(
  //                         fontSize: 16,
  //                         color: Colors.grey[800],
  //                       ),
  //                     ),
  //                     SizedBox(height: 8),
  //                     Text(
  //                       'Age: ${patient.age}',
  //                       style: TextStyle(
  //                         fontSize: 16,
  //                         color: Colors.grey[800],
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             );
  //           },
  //         );
  //       },
  //     ),
  //   );
  // }


  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: PreferredSize(
      preferredSize: Size.fromHeight(70),
      child: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal.shade400, Colors.teal.shade900],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        title: Row(
          children: [
            Icon(Icons.people_alt, size: 28, color: Colors.white),
            SizedBox(width: 12),
            Text(
              'Patient List',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        centerTitle: false,
      ),
    ),
    body: Consumer<PatientProvider>(
      builder: (context, patientProvider, child) {
        if (patientProvider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (patientProvider.patients.isEmpty) {
          return Center(child: Text('No patients found.'));
        }

        return ListView.builder(
          itemCount: patientProvider.patients.length,
          itemBuilder: (context, index) {
            final patient = patientProvider.patients[index];
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Patient Code: ${patient.patientCode}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Patient Name: ${patient.patientName}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Gender: ${patient.gender}',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[800],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Age: ${patient.age}',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[800],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ),
  );
}

}



