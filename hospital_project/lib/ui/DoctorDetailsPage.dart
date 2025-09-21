// import 'package:flutter/material.dart';

// class DoctorDetailsPage extends StatelessWidget {
//   final Map<String, dynamic> doctor;

//   const DoctorDetailsPage({super.key, required this.doctor});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(doctor['doctorName'] ?? "Details")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Name: ${doctor['doctorName']}"),
//             Text("Specialize: ${doctor['specialize']}"),
//             Text("Email: ${doctor['email']}"),
//             Text("Room Number: ${doctor['roomNumber']}"),
//             Text("Availability: ${doctor['availability']}"),
//             Text("Description: ${doctor['description']}"),
//           ],
//         ),
//       ),
//     );
//   }
// }




















////image soho view page:::::
// class DoctorDetailsPage extends StatelessWidget {
//   final Doctor doctor;

//   const DoctorDetailsPage({Key? key, required this.doctor}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Appointment with ${doctor.doctorName}')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Image.network(doctor.image!),
//             const SizedBox(height: 10),
//             Text("Specialize: ${doctor.specialize}"),
//             Text("Contact: ${doctor.email}"),
//             Text("Email: ${doctor.email}"),
//             Text("Availability: ${doctor.availability}"),
//             Text("Room No: ${doctor.roomNumber}"),
//             Text("Description: ${doctor.description}"),
//             // Add Appointment Form here...
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';

class DoctorDetailsPage extends StatelessWidget {
  final Map<String, dynamic> doctor;

  const DoctorDetailsPage({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Gradient AppBar
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade400, Colors.blue.shade900],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          title: Row(
            children: [
              Icon(Icons.medical_services, color: Colors.white),
              SizedBox(width: 12),
              Text(
                doctor['doctorName'] ?? "Doctor Details",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
        ),
      ),

      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Doctor Avatar
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundImage: doctor['image'] != null
                  ? NetworkImage(doctor['image'])
                  : AssetImage('assets/doctor_placeholder.png') as ImageProvider,
            ),
          ),
          SizedBox(height: 16),

          // Cards for Doctor Info
          InfoCard(
            title: "Name",
            value: doctor['doctorName'],
            icon: Icons.person,
          ),
          InfoCard(
            title: "Specialize",
            value: doctor['specialize'],
            icon: Icons.medical_services,
          ),
          InfoCard(
            title: "Email",
            value: doctor['email'],
            icon: Icons.email,
          ),
          InfoCard(
            title: "Room Number",
            value: doctor['roomNumber'],
            icon: Icons.meeting_room,
          ),
          InfoCard(
            title: "Availability",
            value: doctor['availability'],
            icon: Icons.access_time,
          ),
          InfoCard(
            title: "Description",
            value: doctor['description'],
            icon: Icons.description,
          ),
        ],
      ),
    );
  }
}

// Reusable InfoCard widget
class InfoCard extends StatelessWidget {
  final String title;
  final String? value;
  final IconData? icon;

  const InfoCard({super.key, required this.title, this.value, this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            if (icon != null)
              Icon(icon, color: Colors.blue.shade700),
            if (icon != null)
              SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.grey[700])),
                  SizedBox(height: 6),
                  Text(value ?? "-",
                      style: TextStyle(fontSize: 16, color: Colors.black87)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
