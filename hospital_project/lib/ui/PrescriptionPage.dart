import 'package:flutter/material.dart';
import 'package:hospital_project/model/Appointment.dart';
import 'package:hospital_project/model/Doctor.dart';
import 'package:hospital_project/model/Patient.dart';
import 'package:hospital_project/ui/ViewPrescriptionPage%20.dart';
// ... (keep all your existing imports)

class PrescriptionPage extends StatefulWidget {
  // ... (keep all your existing constructor and fields)
    final Doctor doctor;
  final Patient patient;
  final Appointment appointment;

  const PrescriptionPage({
    Key? key,
    required this.doctor,
    required this.patient,
    required this.appointment,
  }) : super(key: key);

  @override
  _PrescriptionPageState createState() => _PrescriptionPageState();
}

class _PrescriptionPageState extends State<PrescriptionPage> {
  // ... (keep all your existing state variables and methods)
   // Dynamic data lists
  List<Map<String, dynamic>> medicines = [];
  List<Map<String, dynamic>> tests = [];

  // Dropdown options
  final List<String> medicineOptions = ['Paracetamol', 'Ibuprofen', 'Amoxicillin'];
  final List<String> testNames = ['Blood Test', 'X-Ray', 'MRI'];
  final List<String> testTypes = ['Pathology', 'Radiology'];
  final List<String> unitOptions = ['mg', 'ml', 'cm'];

  // --- Medicine Methods ---
  void addMedicine() {
    setState(() {
      medicines.add({
        'medicineCode': '',
        'medicineName': '',
        'dose': '',
        'frequency': '',
        'duration': ''
      });
    });
  }

  void removeMedicine(int index) {
    setState(() {
      medicines.removeAt(index);
    });
  }

  // --- Test Methods ---
  void addTest() {
    setState(() {
      tests.add({
        'testCode': '',
        'testName': '',
        'testType': '',
        'description': '',
        'unit': '',
        'normalRange': ''
      });
    });
  }

  void removeTest(int index) {
    setState(() {
      tests.removeAt(index);
    });
  }
void submitPrescription() {
  // Convert to Map if Prescription_pdf requires Map format
  final List<Map<String, dynamic>> medicineMaps = medicines.map((map) => {
    'medicineCode': map['medicineCode'] ?? '',
    'medicineName': map['medicineName'] ?? '',
    'dose': map['dose'] ?? '',
    'frequency': map['frequency'] ?? '',
    'duration': map['duration'] ?? '',
  }).toList();

  final List<Map<String, dynamic>> testMaps = tests.map((map) => {
    'testCode': map['testCode'] ?? '',
    'testName': map['testName'] ?? '',
    'testType': map['testType'] ?? '',
    'description': map['description'] ?? '',
    'unit': map['unit'] ?? '',
    'normalRange': map['normalRange'] ?? '',
  }).toList();

  //  //////ager code ar jonno:::::::
  // Navigator.push(
  //   context,
  //   MaterialPageRoute(
  //     //builder: (_) => Prescription_pdf(
  //     builder: (_) => ViewPrescriptionWithPdfPage(
  //       doctor: widget.doctor,
  //       patient: widget.patient,
  //       appointment: widget.appointment,
  //       medicines: medicineMaps, // Pass as List<Map>
  //       tests: testMaps,         // Pass as List<Map>
  //     ),
  //   ),
  // );


  Navigator.push(
  context,
  MaterialPageRoute(
    //builder: (_) => ViewPrescriptionPage(
    builder: (_) => ViewPrescriptionWithPdfPage(
      doctor: widget.doctor,
      patient: widget.patient,
      appointment: widget.appointment,
      medicines: medicines,
      tests: tests,
    ),
  ),
);
}

  // --- NEW: Responsive Card Builder ---
  Widget buildResponsiveCard(String title, List<Widget> children) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.symmetric(
        vertical: 8,
        horizontal: MediaQuery.of(context).size.width > 600 ? 12 : 4,
      ),
      child: Padding(
        padding: EdgeInsets.all(MediaQuery.of(context).size.width > 600 ? 12 : 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width > 600 ? 18 : 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }

  // --- NEW: Responsive Form Field ---
  Widget buildResponsiveField({
    required String label,
    required Function(String) onChanged,
    String? value,
    bool isDropdown = false,
    List<String>? items,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: isDropdown
          ? DropdownButtonFormField<String>(
              value: value?.isEmpty ?? true ? null : value,
              items: items?.map((item) => DropdownMenuItem(
                    value: item,
                    child: Text(
                      item,
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width > 600 ? 16 : 14,
                      ),
                    ),
                  )).toList(),
              onChanged: (v) => onChanged(v ?? ''),
              decoration: InputDecoration(
                labelText: label,
                contentPadding: EdgeInsets.symmetric(
                  vertical: MediaQuery.of(context).size.width > 600 ? 16 : 12,
                  horizontal: 12,
                ),
              ),
            )
          : TextField(
              onChanged: onChanged,
              decoration: InputDecoration(
                labelText: label,
                contentPadding: EdgeInsets.symmetric(
                  vertical: MediaQuery.of(context).size.width > 600 ? 16 : 12,
                  horizontal: 12,
                ),
              ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Prescription'),
        centerTitle: isMobile,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 8 : 16),
        child: Column(
          children: [
            // Patient Info - Now Responsive
            buildResponsiveCard('Patient Details', [
              _buildInfoRow('ID:', widget.patient.id),
              _buildInfoRow('Name:', widget.patient.patientName),
              _buildInfoRow('Code:', widget.patient.patientCode),
              _buildInfoRow('Age:', widget.patient.age),
              _buildInfoRow(
                'DOB:',
                widget.patient.dob != null
                    ? widget.patient.dob!.toLocal().toString().split(' ')[0]
                    : '',
              ),
              _buildInfoRow('Gender:', widget.patient.gender),
              _buildInfoRow('Contact:', widget.patient.phone),
              _buildInfoRow(
                'Last Visit:',
                widget.patient.lastVisit != null
                    ? widget.patient.lastVisit!.toLocal().toString().split(' ')[0]
                    : '',
              ),
            ]),

            // Doctor Info - Now Responsive
            buildResponsiveCard('Doctor Details', [
              _buildInfoRow('ID:', widget.doctor.id),
              _buildInfoRow('Code:', widget.doctor.doctorCode),
              _buildInfoRow('Name:', widget.doctor.doctorName),
              _buildInfoRow('Specialize:', widget.doctor.specialize ?? ''),
              _buildInfoRow('Contact:', widget.doctor.contact ?? ''),
              _buildInfoRow('Availability:', widget.doctor.availability ?? ''),
              _buildInfoRow('Email:', widget.doctor.email ?? ''),
              _buildInfoRow('Room Number:', widget.doctor.roomNumber ?? ''),
            ]),

            // Appointment Info - Now Responsive
            buildResponsiveCard('Appointment Details', [
              _buildInfoRow('ID:', widget.appointment.id),
              _buildInfoRow('Code:', widget.appointment.appointmentCode ?? ''),
              _buildInfoRow('Department:', widget.appointment.department ?? ''),
              _buildInfoRow('Date:', widget.appointment.date ?? ''),
              _buildInfoRow('Status:', widget.appointment.status ?? ''),
              _buildInfoRow('Medical History:', widget.appointment.madicleHistry ?? ''),
              _buildInfoRow('Booking Date:', widget.appointment.bookingDate ?? ''),
              _buildInfoRow('Payment Status:', widget.appointment.paymentStatus ?? ''),
            ]),

            const SizedBox(height: 16),

            // Medicines Section - Now Responsive
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 8 : 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Medicines',
                    style: TextStyle(
                      fontSize: isMobile ? 16 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: addMedicine,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 12 : 16,
                        vertical: isMobile ? 8 : 12,
                      ),
                    ),
                    child: Text(
                      '+ Add Medicine',
                      style: TextStyle(fontSize: isMobile ? 12 : 14),
                    ),
                  ),
                ],
              ),
            ),
            ...medicines.asMap().entries.map((entry) {
              int i = entry.key;
              var med = entry.value;
              return Card(
                margin: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: isMobile ? 8 : 16,
                ),
                child: Padding(
                  padding: EdgeInsets.all(isMobile ? 8 : 12),
                  child: Column(
                    children: [
                      buildResponsiveField(
                        label: 'Medicine Code',
                        onChanged: (v) => med['medicineCode'] = v,
                        value: med['medicineCode'],
                      ),
                      buildResponsiveField(
                        label: 'Select Medicine',
                        onChanged: (v) => setState(() => med['medicineName'] = v ?? ''),
                        value: med['medicineName'],
                        isDropdown: true,
                        items: medicineOptions,
                      ),
                      buildResponsiveField(
                        label: 'Dose',
                        onChanged: (v) => med['dose'] = v,
                        value: med['dose'],
                      ),
                      buildResponsiveField(
                        label: 'Frequency',
                        onChanged: (v) => med['frequency'] = v,
                        value: med['frequency'],
                      ),
                      buildResponsiveField(
                        label: 'Duration',
                        onChanged: (v) => med['duration'] = v,
                        value: med['duration'],
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          icon: Icon(Icons.delete,
                              color: Colors.red,
                              size: isMobile ? 20 : 24),
                          onPressed: () => removeMedicine(i),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 16),

            // Tests Section - Now Responsive
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 8 : 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Lab Tests',
                    style: TextStyle(
                      fontSize: isMobile ? 16 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: addTest,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 12 : 16,
                        vertical: isMobile ? 8 : 12,
                      ),
                    ),
                    child: Text(
                      '+ Add Test',
                      style: TextStyle(fontSize: isMobile ? 12 : 14),
                    ),
                  ),
                ],
              ),
            ),
            ...tests.asMap().entries.map((entry) {
              int j = entry.key;
              var test = entry.value;
              return Card(
                margin: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: isMobile ? 8 : 16,
                ),
                child: Padding(
                  padding: EdgeInsets.all(isMobile ? 8 : 12),
                  child: Column(
                    children: [
                      buildResponsiveField(
                        label: 'Test Code',
                        onChanged: (v) => test['testCode'] = v,
                        value: test['testCode'],
                      ),
                      buildResponsiveField(
                        label: 'Select Test Name',
                        onChanged: (v) => setState(() => test['testName'] = v ?? ''),
                        value: test['testName'],
                        isDropdown: true,
                        items: testNames,
                      ),
                      buildResponsiveField(
                        label: 'Select Test Type',
                        onChanged: (v) => setState(() => test['testType'] = v ?? ''),
                        value: test['testType'],
                        isDropdown: true,
                        items: testTypes,
                      ),
                      buildResponsiveField(
                        label: 'Description',
                        onChanged: (v) => test['description'] = v,
                        value: test['description'],
                      ),
                      buildResponsiveField(
                        label: 'Select Unit',
                        onChanged: (v) => setState(() => test['unit'] = v),
                        value: test['unit'],
                        isDropdown: true,
                        items: unitOptions,
                      ),
                      buildResponsiveField(
                        label: 'Normal Range',
                        onChanged: (v) => test['normalRange'] = v,
                        value: test['normalRange'],
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          icon: Icon(Icons.delete,
                              color: Colors.red,
                              size: isMobile ? 20 : 24),
                          onPressed: () => removeTest(j),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 16),

            // Prescribe Button - Now Responsive
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 8 : 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: submitPrescription,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: isMobile ? 12 : 16),
                  ),
                  child: Text(
                    'Prescribe',
                    style: TextStyle(fontSize: isMobile ? 16 : 18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method for info rows
  Widget _buildInfoRow(String label, dynamic value) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    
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
}
















// import 'package:flutter/material.dart';
// import 'package:hospital_project/model/Appointment.dart';
// import 'package:hospital_project/model/Doctor.dart';
// import 'package:hospital_project/model/Medicine.dart';
// import 'package:hospital_project/model/Patient.dart';
// import 'package:hospital_project/ui/Prescription_pdf.dart';

// ////full code ok:::::

// class PrescriptionPage extends StatefulWidget {
//   final Doctor doctor;
//   final Patient patient;
//   final Appointment appointment;

//   const PrescriptionPage({
//     Key? key,
//     required this.doctor,
//     required this.patient,
//     required this.appointment,
//   }) : super(key: key);

//   @override
//   _PrescriptionPageState createState() => _PrescriptionPageState();
// }

// class _PrescriptionPageState extends State<PrescriptionPage> {
//   // Dynamic data lists
//   List<Map<String, dynamic>> medicines = [];
//   List<Map<String, dynamic>> tests = [];

//   // Dropdown options
//   final List<String> medicineOptions = ['Paracetamol', 'Ibuprofen', 'Amoxicillin'];
//   final List<String> testNames = ['Blood Test', 'X-Ray', 'MRI'];
//   final List<String> testTypes = ['Pathology', 'Radiology'];
//   final List<String> unitOptions = ['mg', 'ml', 'cm'];

//   // --- Medicine Methods ---
//   void addMedicine() {
//     setState(() {
//       medicines.add({
//         'medicineCode': '',
//         'medicineName': '',
//         'dose': '',
//         'frequency': '',
//         'duration': ''
//       });
//     });
//   }

//   void removeMedicine(int index) {
//     setState(() {
//       medicines.removeAt(index);
//     });
//   }

//   // --- Test Methods ---
//   void addTest() {
//     setState(() {
//       tests.add({
//         'testCode': '',
//         'testName': '',
//         'testType': '',
//         'description': '',
//         'unit': '',
//         'normalRange': ''
//       });
//     });
//   }

//   void removeTest(int index) {
//     setState(() {
//       tests.removeAt(index);
//     });
//   }
// void submitPrescription() {
//   // Convert to Map if Prescription_pdf requires Map format
//   final List<Map<String, dynamic>> medicineMaps = medicines.map((map) => {
//     'medicineCode': map['medicineCode'] ?? '',
//     'medicineName': map['medicineName'] ?? '',
//     'dose': map['dose'] ?? '',
//     'frequency': map['frequency'] ?? '',
//     'duration': map['duration'] ?? '',
//   }).toList();

//   final List<Map<String, dynamic>> testMaps = tests.map((map) => {
//     'testCode': map['testCode'] ?? '',
//     'testName': map['testName'] ?? '',
//     'testType': map['testType'] ?? '',
//     'description': map['description'] ?? '',
//     'unit': map['unit'] ?? '',
//     'normalRange': map['normalRange'] ?? '',
//   }).toList();

//   Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (_) => Prescription_pdf(
//         doctor: widget.doctor,
//         patient: widget.patient,
//         appointment: widget.appointment,
//         medicines: medicineMaps, // Pass as List<Map>
//         tests: testMaps,         // Pass as List<Map>
//       ),
//     ),
//   );
// }

//   // --- Card Builder ---
//   Widget buildCard(String title, List<Widget> children) {
//     return Card(
//       elevation: 3,
//       margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 8),
//             ...children,
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {

//     double screenWidth = MediaQuery.of(context).size.width;
//     bool isMobile = screenWidth < 600;

//     TextStyle headingStyle = TextStyle(
//       fontSize: isMobile ? 16 : 20,
//       fontWeight: FontWeight.bold,
//     );
//     return Scaffold(
//       appBar: AppBar(title: const Text('Prescription')),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(8),
//         child: Column(
//           children: [
//             // Patient Info
//             buildCard('Patient Details', [            
//                     Text('ID: ${widget.patient.id}'),
//                     Text('Name: ${widget.patient.patientName}'),                  
//                     Text('Code: ${widget.patient.patientCode}'),
//                     Text('Age: ${widget.patient.age}'),
//                     Text('DOB: ${widget.patient.dob != null ?widget.patient.dob!.toLocal().toString().split(' ')[0]: ''}'),
//                      Text('Gender: ${widget.patient.gender}'),
//                      Text('Contact: ${widget.patient.phone}'),
//                     Text( 'Last Visit: ${widget.patient.lastVisit != null ? widget.patient.lastVisit!.toLocal().toString().split(' ')[0] : ''}'),
//             ]),

//             // Doctor Info
//             buildCard('Doctor Details', [           
//                     Text('ID: ${widget.doctor.id}'),                  
//                     Text('Code: ${widget.doctor.doctorCode}'),
//                     Text('Name: ${widget.doctor.doctorName}'),
//                     Text('Specialize: ${widget.doctor.specialize ?? ''}'),
//                     Text('Contact: ${widget.doctor.contact ?? ''}'),
//                     Text('Availability: ${widget.doctor.availability ?? ''}'),
//                     Text('Email: ${widget.doctor.email ?? ''}'),
//                     Text('Room Number: ${widget.doctor.roomNumber ?? ''}'), 
//             ]),

//             // Appointment Info
//             buildCard('Appointment Details', [
//               Text('ID: ${widget.appointment.id}'),
//               Text('Appointment Code: ${widget.appointment.appointmentCode ?? ''}'),           
//               Text('Department: ${widget.appointment.department ?? ''}'),
//               Text('Date: ${widget.appointment.date ?? ''}'),
//               Text('Status: ${widget.appointment.status ?? ''}'),
//               Text('Medical History: ${widget.appointment.madicleHistry ?? ''}'),
//               Text('Booking Date: ${widget.appointment.bookingDate ?? ''}'),
//               Text('Payment Status: ${widget.appointment.paymentStatus ?? ''}'),            
//             ]),

//             const SizedBox(height: 16),
//             // Medicines Section
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text('Medicines', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                 ElevatedButton(onPressed: addMedicine, child: const Text('+ Add Medicine')),
//               ],
//             ),
//             ...medicines.asMap().entries.map((entry) {
//               int i = entry.key;
//               var med = entry.value;
//               return Card(
//                 margin: const EdgeInsets.symmetric(vertical: 4),
//                 child: Padding(
//                   padding: const EdgeInsets.all(8),
//                   child: Column(
//                     children: [
//                       TextField(
//                         decoration: const InputDecoration(labelText: 'Medicine Code'),
//                         onChanged: (v) => med['medicineCode'] = v,
//                       ),
//                       DropdownButtonFormField(
//                         value: med['medicineName'].isEmpty ? null : med['medicineName'],
//                         items: medicineOptions
//                             .map((m) => DropdownMenuItem(value: m, child: Text(m)))
//                             .toList(),
//                         onChanged: (v) => setState(() => med['medicineName'] = v),
//                         decoration: const InputDecoration(labelText: 'Select Medicine'),
//                       ),
//                       TextField(
//                         decoration: const InputDecoration(labelText: 'Dose'),
//                         onChanged: (v) => med['dose'] = v,
//                       ),
//                       TextField(
//                         decoration: const InputDecoration(labelText: 'Frequency'),
//                         onChanged: (v) => med['frequency'] = v,
//                       ),
//                       TextField(
//                         decoration: const InputDecoration(labelText: 'Duration'),
//                         onChanged: (v) => med['duration'] = v,
//                       ),
//                       Align(
//                         alignment: Alignment.centerRight,
//                         child: IconButton(
//                           icon: const Icon(Icons.delete, color: Colors.red),
//                           onPressed: () => removeMedicine(i),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               );
//             }),

//             const SizedBox(height: 16),

//             // Tests Section
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text('Lab Tests', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                 ElevatedButton(onPressed: addTest, child: const Text('+ Add Test')),
//               ],
//             ),
//             ...tests.asMap().entries.map((entry) {
//               int j = entry.key;
//               var test = entry.value;
//               return Card(
//                 margin: const EdgeInsets.symmetric(vertical: 4),
//                 child: Padding(
//                   padding: const EdgeInsets.all(8),
//                   child: Column(
//                     children: [
//                       TextField(
//                         decoration: const InputDecoration(labelText: 'Test Code'),
//                         onChanged: (v) => test['testCode'] = v,
//                       ),
//                       DropdownButtonFormField(
//                         value: test['testName'].isEmpty ? null : test['testName'],
//                         items: testNames.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
//                         onChanged: (v) => setState(() => test['testName'] = v),
//                         decoration: const InputDecoration(labelText: 'Select Test Name'),
//                       ),
//                       DropdownButtonFormField(
//                         value: test['testType'].isEmpty ? null : test['testType'],
//                         items: testTypes.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
//                         onChanged: (v) => setState(() => test['testType'] = v),
//                         decoration: const InputDecoration(labelText: 'Select Test Type'),
//                       ),
//                       TextField(
//                         decoration: const InputDecoration(labelText: 'Description'),
//                         onChanged: (v) => test['description'] = v,
//                       ),
//                       DropdownButtonFormField(
//                         value: test['unit'].isEmpty ? null : test['unit'],
//                         items: unitOptions.map((u) => DropdownMenuItem(value: u, child: Text(u))).toList(),
//                         onChanged: (v) => setState(() => test['unit'] = v),
//                         decoration: const InputDecoration(labelText: 'Select Unit'),
//                       ),
//                       TextField(
//                         decoration: const InputDecoration(labelText: 'Normal Range'),
//                         onChanged: (v) => test['normalRange'] = v,
//                       ),
//                       Align(
//                         alignment: Alignment.centerRight,
//                         child: IconButton(
//                           icon: const Icon(Icons.delete, color: Colors.red),
//                           onPressed: () => removeTest(j),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               );
//             }),

//             const SizedBox(height: 16),

//             // Prescribe Button
//             ElevatedButton(
//               onPressed: submitPrescription,
//               child: const Text('Prescribe'),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }


