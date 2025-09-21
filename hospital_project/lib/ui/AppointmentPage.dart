// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Appointment.dart';
// import 'package:hospital_project/model/Doctor.dart';
// import 'package:hospital_project/model/Patient.dart';
// import 'package:hospital_project/provider/Appointmentrovider.dart';
// import 'package:hospital_project/ui/AppPaymentPage.dart';
// import 'package:hospital_project/ui/PrescriptionListPage.dart';
// import 'package:provider/provider.dart';

// class AppointmentPage extends StatefulWidget {
  
//   @override
//   _AppointmentPageState createState() => _AppointmentPageState();
// }

// class _AppointmentPageState extends State<AppointmentPage> {
//   final _formKey = GlobalKey<FormState>();
//   int? patientId;
//   int? doctorId;
//   int? appointmentCode;
//   String? department;
//   int? status;
//   String? madicleHistry;
//   String? paymentStatus;
//   DateTime? date;
//   DateTime? bookingDate;
  
 

//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       final provider = context.read<AppointmentProvider>();
//       provider.fetchPatients();
//       provider.fetchDoctors();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<AppointmentProvider>(
//       builder: (context, provider, _) {
//         return Scaffold(
//           appBar: AppBar(title: Text("Add Appointment")),
//           body: SingleChildScrollView(
//             padding: EdgeInsets.all(16),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 children: [
//                   DropdownButtonFormField<int>(
//                     value: patientId,
//                     onChanged: (val) => setState(() => patientId = val),
//                     decoration: InputDecoration(labelText: "Choose Patient"),
//                     items: provider.patients.map((Patient p) {
//                       return DropdownMenuItem(
//                         value: p.id,
//                         child: Text(p.patientName ?? ''),
//                       );
//                     }).toList(),
//                   ),
//                   DropdownButtonFormField<int>(
//                     value: doctorId,
//                     onChanged: (val) => setState(() => doctorId = val),
//                     decoration: InputDecoration(labelText: "Choose Doctor"),
//                     items: provider.doctors.map((Doctor d) {
//                       return DropdownMenuItem(
//                         value: d.id,
//                         child: Text(d.doctorName ?? ''),
//                       );
//                     }).toList(),
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Appointment Code'),
//                     keyboardType: TextInputType.number,
//                     onChanged: (val) => appointmentCode = int.tryParse(val),
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Date'),
//                     readOnly: true,
//                     onTap: () async {
//                       final picked = await showDatePicker(
//                         context: context,
//                         initialDate: DateTime.now(),
//                         firstDate: DateTime(2000),
//                         lastDate: DateTime(2100),
//                       );
//                       if (picked != null) setState(() => date = picked);
//                     },
//                     controller: TextEditingController(
//                       text: date != null
//                           ? date!.toIso8601String().split('T').first
//                           : '',
//                     ),
//                   ),
//                   DropdownButtonFormField<String>(
//                     value: department,
//                     decoration: InputDecoration(labelText: 'Department'),
//                     items: [
//                       'Pathology', 'Neurology', 'Cardiology',
//                       'Orthopedics', 'Pediatrics', 'Dermatologist', 'Ophthalmologist'
//                     ].map((dep) => DropdownMenuItem(
//                       value: dep,
//                       child: Text(dep),
//                     )).toList(),
//                     onChanged: (val) => setState(() => department = val),
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Status'),
//                     keyboardType: TextInputType.number,
//                     onChanged: (val) => status = int.tryParse(val),
//                   ),
//                   DropdownButtonFormField<String>(
//                     value: madicleHistry,
//                     decoration: InputDecoration(labelText: 'Medical History'),
//                     items: [
//                       'Diabetes', 'Hypertension', 'Heart Disease', 'Asthma',
//                       'Cancer', 'Thyroid', 'None'
//                     ].map((item) => DropdownMenuItem(
//                       value: item,
//                       child: Text(item),
//                     )).toList(),
//                     onChanged: (val) => setState(() => madicleHistry = val),
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Booking Date'),
//                     readOnly: true,
//                     onTap: () async {
//                       final picked = await showDatePicker(
//                         context: context,
//                         initialDate: DateTime.now(),
//                         firstDate: DateTime(2000),
//                         lastDate: DateTime(2100),
//                       );
//                       if (picked != null) setState(() => bookingDate = picked);
//                     },
//                     controller: TextEditingController(
//                       text: bookingDate != null
//                           ? bookingDate!.toIso8601String().split('T').first
//                           : '',
//                     ),
//                   ),
//                   DropdownButtonFormField<String>(
//                     value: paymentStatus,
//                     decoration: InputDecoration(labelText: 'Payment Status'),
//                     items: ['Paid', 'Due'].map((item) => DropdownMenuItem(
//                       value: item,
//                       child: Text(item),
//                     )).toList(),
//                     onChanged: (val) => setState(() => paymentStatus = val),
//                   ),
//                   SizedBox(height: 16),
              


//                    ElevatedButton(
//                     onPressed: () {
//                       if (_formKey.currentState!.validate()) {
//                         final selectedPatient = provider.patients
//                             .firstWhere((p) => p.id == patientId);
//                         final selectedDoctor = provider.doctors
//                             .firstWhere((d) => d.id == doctorId);

//                         final newAppointment = Appointment(
//                           appointmentCode: appointmentCode,
//                           patientId: patientId,
//                           patientName: selectedPatient.patientName,
//                           doctorId: doctorId,
//                           doctorName: selectedDoctor.doctorName,
//                           date: date,
//                           department: department,
//                           status: status,
//                           madicleHistry: madicleHistry,
//                           bookingDate: bookingDate,
//                           paymentStatus: paymentStatus,
//                         );

//                         provider.addAppointment(newAppointment);
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                  builder: (_) => AppPaymentPage(
//                                      patient: selectedPatient,
//                                   ),
//                             ),
//                           );

//                         // Reset fields
//                         setState(() {
//                           patientId = null;
//                           doctorId = null;
//                           appointmentCode = null;
//                           department = null;
//                           status = null;
//                           madicleHistry = null;
//                           paymentStatus = null;
//                           date = null;
//                           bookingDate = null;
//                         });

//                         _formKey.currentState?.reset();
//                         FocusScope.of(context).unfocus();
//                       }
                      
//                     },
//                     child: Text("Save"),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }





       




// import 'package:flutter/material.dart';

// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Appointment.dart';
// import 'package:hospital_project/model/Doctor.dart';
// import 'package:hospital_project/model/Patient.dart';
// import 'package:hospital_project/provider/Appointment.dart';
// import 'package:provider/provider.dart';



// //////save and show full code:::::

// class AppointmentPage extends StatefulWidget {
//   @override
//   _AppointmentPageState createState() => _AppointmentPageState();
// }

// class _AppointmentPageState extends State<AppointmentPage> {
//   final _formKey = GlobalKey<FormState>();
//   int? patientId;
//   int? doctorId;
//   int? appointmentCode;
//   String? department;
//   int? status;
//   String? madicleHistry;
//   String? paymentStatus;
//   DateTime? date;
//   DateTime? bookingDate;

//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       final provider = context.read<AppointmentProvider>();
//       provider.fetchAppointments();
//       provider.fetchPatients(); // your method to fetch patient list
//       provider.fetchDoctors(); // your method to fetch doctor list
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<AppointmentProvider>(
//       builder: (context, provider, _) {
//         return Scaffold(
//           appBar: AppBar(title: Text("Appointments")),
//           body: SingleChildScrollView(
//             padding: EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 Form(
//                   key: _formKey,
//                   child: Column(
//                     children: [
//                       DropdownButtonFormField<int>(
//                         value: patientId,
//                         onChanged: (val) => setState(() => patientId = val),
//                         decoration: InputDecoration(labelText: "Choose Patient"),
//                         items: provider.patients.map((Patient p) {
//                           return DropdownMenuItem(
//                             value: p.id,
//                             child: Text(p.patientName ?? ''),
//                           );
//                         }).toList(),
//                       ),
//                       DropdownButtonFormField<int>(
//                         value: doctorId,
//                         onChanged: (val) => setState(() => doctorId = val),
//                         decoration: InputDecoration(labelText: "Choose Doctor"),
//                         items: provider.doctors.map((Doctor d) {
//                           return DropdownMenuItem(
//                             value: d.id,
//                             child: Text(d.doctorName ?? ''),
//                           );
//                         }).toList(),
//                       ),
//                       TextFormField(
//                         decoration: InputDecoration(labelText: 'Appointment Code'),
//                         keyboardType: TextInputType.number,
//                         onChanged: (val) => appointmentCode = int.tryParse(val),
//                       ),
//                       TextFormField(
//                         decoration: InputDecoration(labelText: 'Date'),
//                         readOnly: true,
//                         onTap: () async {
//                           final picked = await showDatePicker(
//                             context: context,
//                             initialDate: DateTime.now(),
//                             firstDate: DateTime(2000),
//                             lastDate: DateTime(2100),
//                           );
//                           if (picked != null) setState(() => date = picked);
//                         },
//                         controller: TextEditingController(
//                           text: date != null ? date!.toIso8601String().split('T').first : '',
//                         ),
//                       ),
//                       DropdownButtonFormField<String>(
//                         value: department,
//                         decoration: InputDecoration(labelText: 'Department'),
//                         items: [
//                           'Pathology', 'Neurology', 'Cardiology',
//                           'Orthopedics', 'Pediatrics', 'Dermatologist', 'Ophthalmologist'
//                         ].map((dep) => DropdownMenuItem(
//                           value: dep,
//                           child: Text(dep),
//                         )).toList(),
//                         onChanged: (val) => setState(() => department = val),
//                       ),
//                       TextFormField(
//                         decoration: InputDecoration(labelText: 'Status'),
//                         keyboardType: TextInputType.number,
//                         onChanged: (val) => status = int.tryParse(val),
//                       ),
//                       DropdownButtonFormField<String>(
//                         value: madicleHistry,
//                         decoration: InputDecoration(labelText: 'Medical History'),
//                         items: [
//                           'Diabetes', 'Hypertension', 'Heart Disease', 'Asthma',
//                           'Cancer', 'Thyroid', 'None'
//                         ].map((item) => DropdownMenuItem(
//                           value: item,
//                           child: Text(item),
//                         )).toList(),
//                         onChanged: (val) => setState(() => madicleHistry = val),
//                       ),
//                       TextFormField(
//                         decoration: InputDecoration(labelText: 'Booking Date'),
//                         readOnly: true,
//                         onTap: () async {
//                           final picked = await showDatePicker(
//                             context: context,
//                             initialDate: DateTime.now(),
//                             firstDate: DateTime(2000),
//                             lastDate: DateTime(2100),
//                           );
//                           if (picked != null) setState(() => bookingDate = picked);
//                         },
//                         controller: TextEditingController(
//                           text: bookingDate != null ? bookingDate!.toIso8601String().split('T').first : '',
//                         ),
//                       ),
//                       DropdownButtonFormField<String>(
//                         value: paymentStatus,
//                         decoration: InputDecoration(labelText: 'Payment Status'),
//                         items: ['Paid', 'Due'].map((item) => DropdownMenuItem(
//                           value: item,
//                           child: Text(item),
//                         )).toList(),
//                         onChanged: (val) => setState(() => paymentStatus = val),
//                       ),
//                       SizedBox(height: 16),
//                       ElevatedButton(          
//                       onPressed: () {
//                           if (_formKey.currentState!.validate()) {
//                             final selectedPatient = provider.patients.firstWhere((p) => p.id == patientId);
//                             final selectedDoctor = provider.doctors.firstWhere((d) => d.id == doctorId);

//                             final newAppointment = Appointment(
//                               appointmentCode: appointmentCode,
//                               patientId: patientId,
//                               patientName: selectedPatient.patientName,
//                               doctorId: doctorId,
//                               doctorName: selectedDoctor.doctorName,
//                               date: date,
//                               department: department,
//                               status: status,
//                               madicleHistry: madicleHistry,
//                               bookingDate: bookingDate,
//                               paymentStatus: paymentStatus,
//                             );

//                             provider.addAppointment(newAppointment);

//                             // ✅ Reset all form values
//                             setState(() {
//                               patientId = null;
//                               doctorId = null;
//                               appointmentCode = null;
//                               department = null;
//                               status = null;
//                               madicleHistry = null;
//                               paymentStatus = null;
//                               date = null;
//                               bookingDate = null;
//                             });

//                             // ✅ Reset form widgets & remove keyboard focus
//                             _formKey.currentState?.reset();
//                             FocusScope.of(context).unfocus();
//                           }
//                         },

//                         child: Text("Save"),
//                       )
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 24),
//                 Divider(),
//                 Text("Appointment List", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//                 ListView.builder(
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: provider.appointments.length,
//                   itemBuilder: (context, index) {
//                     final a = provider.appointments[index];
//                     return Card(
//                       margin: EdgeInsets.symmetric(vertical: 8),
//                       child: ListTile(
//                         title: Text('Code: ${a.appointmentCode}'),
//                         subtitle: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text('Patient: ${a.patientName}'),
//                             Text('Doctor: ${a.doctorName}'),
//                             Text('Dept: ${a.department}'),
//                             Text('Date: ${a.date?.toString().split('T').first ?? ''}'),
//                             Text('Booking: ${a.bookingDate?.toString().split('T').first ?? ''}'),
//                             Text('Status: ${a.status}, Payment: ${a.paymentStatus}'),
//                             Text('History: ${a.madicleHistry}'),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:hospital_project/model/Appointment.dart';
import 'package:hospital_project/model/Doctor.dart';
import 'package:hospital_project/model/Patient.dart';
import 'package:hospital_project/provider/Appointmentrovider.dart';
import 'package:hospital_project/ui/AppPaymentPage.dart';
import 'package:provider/provider.dart';

class AppointmentPage extends StatefulWidget {
  @override
  _AppointmentPageState createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  final _formKey = GlobalKey<FormState>();
  int? patientId;
  int? doctorId;
  int? appointmentCode;
  String? department;
  int? status;
  String? madicleHistry;
  String? paymentStatus;
  DateTime? date;
  DateTime? bookingDate;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = context.read<AppointmentProvider>();
      provider.fetchPatients();
      provider.fetchDoctors();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppointmentProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          // Gradient AppBar
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(70),
            child: AppBar(
              flexibleSpace: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple, Colors.deepPurpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              title: Text(
                "Add Appointment",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              centerTitle: true,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
              ),
            ),
          ),

          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 8,
              shadowColor: Colors.deepPurpleAccent,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      buildDropdown<int>(
                        label: "Choose Patient",
                        value: patientId,
                        items: provider.patients.map((Patient p) => DropdownMenuItem(
                          value: p.id,
                          child: Text(p.patientName ?? ''),
                        )).toList(),
                        onChanged: (val) => setState(() => patientId = val),
                      ),
                      buildDropdown<int>(
                        label: "Choose Doctor",
                        value: doctorId,
                        items: provider.doctors.map((Doctor d) => DropdownMenuItem(
                          value: d.id,
                          child: Text(d.doctorName ?? ''),
                        )).toList(),
                        onChanged: (val) => setState(() => doctorId = val),
                      ),
                      buildTextField(
                        label: "Appointment Code",
                        keyboardType: TextInputType.number,
                        onChanged: (val) => appointmentCode = int.tryParse(val),
                      ),
                      buildDatePicker(
                        label: "Appointment Date",
                        selectedDate: date,
                        onDateSelected: (val) => setState(() => date = val),
                      ),
                      buildDropdown<String>(
                        label: "Department",
                        value: department,
                        items: [
                          'Pathology', 'Neurology', 'Cardiology',
                          'Orthopedics', 'Pediatrics', 'Dermatologist', 'Ophthalmologist'
                        ].map((dep) => DropdownMenuItem(value: dep, child: Text(dep))).toList(),
                        onChanged: (val) => setState(() => department = val),
                      ),
                      buildTextField(
                        label: "Status",
                        keyboardType: TextInputType.number,
                        onChanged: (val) => status = int.tryParse(val),
                      ),
                      buildDropdown<String>(
                        label: "Medical History",
                        value: madicleHistry,
                        items: ['Diabetes', 'Hypertension', 'Heart Disease', 'Asthma','Cancer', 'Thyroid', 'None']
                            .map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
                        onChanged: (val) => setState(() => madicleHistry = val),
                      ),
                      buildDatePicker(
                        label: "Booking Date",
                        selectedDate: bookingDate,
                        onDateSelected: (val) => setState(() => bookingDate = val),
                      ),
                      buildDropdown<String>(
                        label: "Payment Status",
                        value: paymentStatus,
                        items: ['Paid', 'Due'].map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
                        onChanged: (val) => setState(() => paymentStatus = val),
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              final selectedPatient = provider.patients.firstWhere((p) => p.id == patientId);
                              final selectedDoctor = provider.doctors.firstWhere((d) => d.id == doctorId);

                              final newAppointment = Appointment(
                                appointmentCode: appointmentCode,
                                patientId: patientId,
                                patientName: selectedPatient.patientName,
                                doctorId: doctorId,
                                doctorName: selectedDoctor.doctorName,
                                date: date,
                                department: department,
                                status: status,
                                madicleHistry: madicleHistry,
                                bookingDate: bookingDate,
                                paymentStatus: paymentStatus,
                              );

                              provider.addAppointment(newAppointment);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => AppPaymentPage(patient: selectedPatient),
                                ),
                              );

                              setState(() {
                                patientId = null;
                                doctorId = null;
                                appointmentCode = null;
                                department = null;
                                status = null;
                                madicleHistry = null;
                                paymentStatus = null;
                                date = null;
                                bookingDate = null;
                              });
                              _formKey.currentState?.reset();
                              FocusScope.of(context).unfocus();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 117, 126, 125),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Text("Save", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Helper Widgets
  Widget buildDropdown<T>({required String label, required T? value, required List<DropdownMenuItem<T>> items, required ValueChanged<T?> onChanged}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<T>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.purple.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        items: items,
        onChanged: onChanged,
      ),
    );
  }

  Widget buildTextField({required String label, TextInputType keyboardType = TextInputType.text, ValueChanged<String>? onChanged}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.purple.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onChanged: onChanged,
      ),
    );
  }

  Widget buildDatePicker({required String label, required DateTime? selectedDate, required ValueChanged<DateTime> onDateSelected}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        readOnly: true,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.purple.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        controller: TextEditingController(
          text: selectedDate != null ? selectedDate.toIso8601String().split('T').first : '',
        ),
        onTap: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: selectedDate ?? DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
          );
          if (picked != null) onDateSelected(picked);
        },
      ),
    );
  }
}
