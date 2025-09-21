import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:hospital_project/ui/AppointmentPage.dart';
import 'package:hospital_project/ui/DoctorDetailsPage.dart';

class DepartmentPage extends StatefulWidget {
  const DepartmentPage({Key? key}) : super(key: key);

  @override
  State<DepartmentPage> createState() => _DepartmentPageState();
}

class _DepartmentPageState extends State<DepartmentPage> {
  final String baseUrl = "http://localhost:8080";
  List<dynamic> doctors = [];
  List<dynamic> filteredDoctors = [];
  List<String> specialize = [];
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    fetchDoctors();
  }

  Future<void> fetchDoctors() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/api/doctor'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          doctors = data;
          filteredDoctors = doctors;

         specialize = doctors.map((d) {
          final deptField = d['specialize']; // প্রথমে ভেরিয়েবলে রাখো
          if (deptField is String) {
            return deptField;
          } else if (deptField is Map && deptField['name'] != null) {
            return deptField['name'] as String;
          }
          return "";
        }).where((dept) => dept.isNotEmpty).toSet().toList();

        });
      } else {
        print("Failed to load doctors");
      }
    } catch (e) {
      print("Error fetching doctors: $e");
    }
  }

  void filterByDepartment(String query) {
  setState(() {
    searchQuery = query;
    if (query.isEmpty) {
      filteredDoctors = doctors;
    } else {
      filteredDoctors = doctors.where((d) {
        String specialize = "";
        // যদি department সরাসরি string হয়
        if (d['specialize'] is String) {
          specialize = d['specialize'] ?? "";
        }
        // যদি department nested object হয়
        else if (d['specialize'] is Map && d['specialize']['name'] != null) {
          specialize = d['specialize']['name'];
        }
        return specialize.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
  });
}


  Widget buildDoctorCard(dynamic doctor) {
    final imageUrl =
        '$baseUrl/image/${doctor["image"] ?? "default.jpg"}';

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.network(
              imageUrl,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  'assets/images/default_doctor.png',
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                );
              },
            ),

          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor['doctorName'] ?? '',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text("Specialize: ${doctor['specialize'] ?? ''}"),
                Text("Email: ${doctor['email'] ?? ''}"),
                Text("Room: ${doctor['roomNumber'] ?? ''}"),
                //Text("Department: ${doctor['department'] ?? ''}"),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DoctorDetailsPage(doctor: doctor),
                          ),
                        );
                      },
                      child: const Text("View Details"),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AppointmentPage(),
                          ),
                        );
                      },
                      child: const Text("Appointment"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Departments'),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          // 🔍 Search Box
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search Department...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: filterByDepartment,
            ),
          ),
          // 🏥 Department list horizontal scroll
          if (specialize.isNotEmpty)
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: specialize.length,
                itemBuilder: (context, index) {
                  final dept = specialize[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ChoiceChip(
                      label: Text(dept),
                      selected: searchQuery.toLowerCase() == dept.toLowerCase(),
                      onSelected: (selected) {
                        filterByDepartment(selected ? dept : "");
                      },
                    ),
                  );
                },
              ),
            ),
          const SizedBox(height: 10),
          // 👨‍⚕️ Doctor Grid View
          Expanded(
            child: filteredDoctors.isEmpty
                ? const Center(child: Text("No doctors found"))
                : LayoutBuilder(
                    builder: (context, constraints) {
                      int crossAxisCount = 1;
                      if (constraints.maxWidth >= 1200) {
                        crossAxisCount = 4;
                      } else if (constraints.maxWidth >= 800) {
                        crossAxisCount = 2;
                      }
                      return GridView.builder(
                        padding: const EdgeInsets.all(12),
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 3 / 4,
                        ),
                        itemCount: filteredDoctors.length,
                        itemBuilder: (context, index) {
                          return buildDoctorCard(filteredDoctors[index]);
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
