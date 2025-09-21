// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:hospital_project/ui/login_page.dart';
// import '../model/user.dart';
// import 'package:http/http.dart' as http;

// class RegisterPage extends StatefulWidget {
//   @override
//   _RegisterPageState createState() => _RegisterPageState();
// }

// class _RegisterPageState extends State<RegisterPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _usernameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   Role? _selectedRole;

//   Future<void> _register() async {
//     if (_formKey.currentState!.validate()) {
//       final response = await http.post(
//         Uri.parse('http://localhost:8080/api/user/register'),
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({
//           'name': _nameController.text,
//           'username': _usernameController.text,
//           'email': _emailController.text,
//           'password': _passwordController.text,
//           'userRole': _selectedRole.toString().split('.').last,
//         }),
//       );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('Registration successful!')));
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => LoginPage()),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('Registration failed: ${response.body}')));
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Register')),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               TextFormField(controller: _nameController, decoration: InputDecoration(labelText: 'Name')),
//               TextFormField(controller: _usernameController, decoration: InputDecoration(labelText: 'Username')),
//               TextFormField(controller: _emailController, decoration: InputDecoration(labelText: 'Email')),
//               TextFormField(controller: _passwordController, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
//               DropdownButtonFormField<Role>(
//                 value: _selectedRole,
//                 hint: Text('Select Role'),
//                 onChanged: (value) => setState(() => _selectedRole = value),
//                 items: Role.values.map((role) {
//                   return DropdownMenuItem(value: role, child: Text(role.toString().split('.').last));
//                 }).toList(),
//               ),
//               SizedBox(height: 16),
//               ElevatedButton(onPressed: _register, child: Text('Register')),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hospital_project/ui/login_page.dart';
import '../model/user.dart';
import 'package:http/http.dart' as http;

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  Role? _selectedRole;

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      final response = await http.post(
        Uri.parse('http://localhost:8080/api/user/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': _nameController.text,
          'username': _usernameController.text,
          'email': _emailController.text,
          'password': _passwordController.text,
          'userRole': _selectedRole.toString().split('.').last,
        }),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Registration successful!')));
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginPage()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Registration failed: ${response.body}')));
      }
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
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Create Account',
                          style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal.shade700)),
                      SizedBox(height: 24),
                      _buildTextField(_nameController, 'Name'),
                      SizedBox(height: 16),
                      _buildTextField(_usernameController, 'Username'),
                      SizedBox(height: 16),
                      _buildTextField(_emailController, 'Email'),
                      SizedBox(height: 16),
                      _buildTextField(_passwordController, 'Password',
                          obscure: true),
                      SizedBox(height: 16),
                      DropdownButtonFormField<Role>(
                        value: _selectedRole,
                        hint: Text('Select Role'),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.teal.shade50,
                        ),
                        onChanged: (value) =>
                            setState(() => _selectedRole = value),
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
                          onPressed: _register,
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            backgroundColor: Colors.teal,
                          ),
                          child: Text('Register',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      SizedBox(height: 12),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => LoginPage()));
                        },
                        child: Text('Already have an account? Login',
                            style: TextStyle(color: Colors.teal.shade700)),
                      ),
                    ],
                  ),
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
      validator: (value) => value == null || value.isEmpty
          ? 'Please enter $label'
          : null,
    );
  }
}
