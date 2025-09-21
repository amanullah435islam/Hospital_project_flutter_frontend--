import 'package:flutter/material.dart';
import 'package:hospital_project/ui/AccountsPage.dart';
import 'package:hospital_project/ui/AppointmentPage.dart';
import 'package:hospital_project/ui/Approve_Appointment.dart';
import 'package:hospital_project/ui/DashboardPage.dart';
import 'package:hospital_project/ui/PrescriptionListPage.dart';
import 'package:hospital_project/ui/ReportPage%20.dart';
import 'package:hospital_project/ui/TextView.dart';

class AdminDashboard extends StatefulWidget {

  const AdminDashboard({super.key});

  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final List<Map<String, dynamic>> modules = [
    {'title': 'Dashboard', 'icon': Icons.local_hospital, 'route': '/dashboard', 'color': Colors.teal},
    {'title': 'Appointments', 'icon': Icons.people, 'route': '/appointments', 'color': Colors.deepPurple},
    {'title': 'Prescriptions', 'icon': Icons.calendar_today, 'route': '/prescriptions', 'color': Colors.orange},
    {'title': 'Accounts', 'icon': Icons.payment, 'route': '/accounts', 'color': Colors.blueAccent},
    {'title': 'Reports', 'icon': Icons.insert_chart, 'route': '/reports', 'color': Colors.redAccent},
    {'title': 'Settings', 'icon': Icons.settings, 'route': '/presList', 'color': Colors.green},
  ];

  void _navigateToPage(BuildContext context, String? route) {
    if (route == '/dashboard') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => DashboardPage()));
    } else if (route == '/appointments') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => ApproveAppointment()));
    } else if (route == '/prescriptions') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => PrescriptionListPage()));
    } else if (route == '/accounts') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => AccountsPage()));
    } else if (route == '/reports') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => ReportPage()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Page not implemented yet.')),
      );
    }
  }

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
                colors: [Colors.teal, Colors.blueAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          title: Text("🏥 HMS Dashboard", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          centerTitle: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
          actions: [IconButton(icon: Icon(Icons.account_circle, size: 30), onPressed: () {})],
        ),
      ),

      // Drawer with colorful header
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              child: Center(
                child: Text("🏥 Hospital Menu", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.deepPurple, Colors.purpleAccent]),
              ),
            ),
            ...modules.map(
              (module) => ListTile(
                leading: CircleAvatar(
                  backgroundColor: module['color'].withOpacity(0.3),
                  child: Icon(module['icon'], color: module['color']),
                ),
                title: Text(module['title'], style: TextStyle(fontWeight: FontWeight.bold)),
                onTap: () => _navigateToPage(context, module['route']),
              ),
            ),
          ],
        ),
      ),

      // Body with GridView
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextView(
              text: "Welcome to Hospital Management System",
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: modules
                    .map(
                      (module) => InkWell(
                        onTap: () => _navigateToPage(context, module['route']),
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [module['color'].withOpacity(0.7), module['color']],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: module['color'].withOpacity(0.4),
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
                                child: Icon(module['icon'], size: 30, color: module['color']),
                              ),
                              SizedBox(height: 12),
                              Text(
                                module['title'],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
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
