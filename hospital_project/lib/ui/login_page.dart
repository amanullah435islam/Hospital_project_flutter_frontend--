// import 'dart:convert';
// import 'package:flutter/material.dart';
// import '../model/user.dart';
// import 'admin_dashboard.dart';
// import 'doctor_dashboard.dart';
// import 'patient_dashboard.dart';
// import 'package:http/http.dart' as http;

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   _LoginPageState createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final _usernameController = TextEditingController();
//   final _passwordController = TextEditingController();
//   Role? _selectedRole;

//   Future<void> _login() async {
//     final response = await http.post(
//       Uri.parse('http://localhost:8080/api/user/login'),
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({
//         'username': _usernameController.text,
//         'password': _passwordController.text,
//         'userRole': _selectedRole.toString().split('.').last,
//       }),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final role = data['role'];

//       if (role == 'AdminPanel') {
//         Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => AdminDashboard()));
//       } else if (role == 'Doctor') {
//         Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => DoctorDashboard()));
//       } else if (role == 'Patient') {
//         Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => PatientDashboard()));
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Unknown role: $role')));
//       }
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed: ${response.body}')));
//     }
//   }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Login")),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             TextField(controller: _usernameController, decoration: InputDecoration(labelText: 'Username')),
//             TextField(controller: _passwordController, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
//             DropdownButtonFormField<Role>(
//               value: _selectedRole,
//               hint: Text("Select Role"),
//               onChanged: (role) => setState(() => _selectedRole = role),
//               items: Role.values.map((role) {
//                 return DropdownMenuItem(
//                   value: role,
//                   child: Text(role.toString().split('.').last),
//                 );
//               }).toList(),
//             ),
//             SizedBox(height: 16),
//             ElevatedButton(onPressed: _login, child: Text("Login")),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import '../model/user.dart';
import 'admin_dashboard.dart';
import 'doctor_dashboard.dart';
import 'patient_dashboard.dart';
import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  Role? _selectedRole;

  Future<void> _login() async {
    final response = await http.post(
      Uri.parse('http://localhost:8080/api/user/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': _usernameController.text,
        'password': _passwordController.text,
        'userRole': _selectedRole.toString().split('.').last,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final role = data['role'];

      if (role == 'AdminPanel') {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => AdminDashboard()));
      } else if (role == 'Doctor') {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => DoctorDashboard()));
      } else if (role == 'Patient') {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => PatientDashboard()));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Unknown role: $role')));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed: ${response.body}')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade200, Colors.teal.shade600],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              margin: EdgeInsets.symmetric(horizontal: 24),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.local_hospital, size: 64, color: Colors.teal),
                    SizedBox(height: 16),
                    Text('Welcome Back!',
                        style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal.shade700)),
                    SizedBox(height: 24),
                    _buildTextField(_usernameController, 'Username'),
                    SizedBox(height: 16),
                    _buildTextField(_passwordController, 'Password', obscure: true),
                    SizedBox(height: 16),
                    DropdownButtonFormField<Role>(
                      value: _selectedRole,
                      hint: Text("Select Role"),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.teal.shade50,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onChanged: (role) => setState(() => _selectedRole = role),
                      items: Role.values.map((role) {
                        return DropdownMenuItem(
                          value: role,
                          child: Text(role.toString().split('.').last),
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          backgroundColor: Colors.teal,
                        ),
                        child: Text('Login',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Don\'t have an account? Register',
                          style: TextStyle(color: Colors.teal.shade700)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {bool obscure = false}) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.teal.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
