import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:hospital_project/provider/AppPaymentProvider.dart';
import 'package:hospital_project/provider/Appointmentrovider.dart';
import 'package:hospital_project/provider/DoctorProvider.dart';
import 'package:hospital_project/provider/PatientProvider.dart';
import 'package:hospital_project/provider/PrescriptionProvider.dart';
import 'package:hospital_project/ui/login_page.dart';
import 'package:hospital_project/ui/register_page.dart';
import 'package:provider/provider.dart';

// void main() {
//   runApp(HospitalApp());
// }

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PatientProvider()),
        ChangeNotifierProvider(create: (_) => DoctorProvider()),
        ChangeNotifierProvider(create: (_) => AppointmentProvider()),
        ChangeNotifierProvider(create: (_) => AppPaymentProvider()),
        ChangeNotifierProvider(create: (_) => PrescriptionProvider()),
      ],
      child: HospitalApp(), // Your root widget
    ),
  );
}


class HospitalApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hospital Management',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<String> bannerImages = [
    "banner1.jpg",
    "banner2.jpg",
    "banner3.png",
  ];

  final List<Map<String, String>> discountedServices = [
    {"title": "Blood Test 20% Off", "image": "test.jpg"},
    {"title": "MRI Scan 15% Off", "image": "mri.jpg"},
    {"title": "X-Ray Special", "image": "xray.jpg"},
    {"title": "CT Scan Special", "image": "ctscan.jpg"},
  ];

  final List<Map<String, String>> popularDoctors = [
    {"title": "Dr. Rahman", "image": "doctor1.jpg"},
    {"title": "Dr. Sayma", "image": "doctor2.jpg"},
    {"title": "Dr. Ayesha", "image": "doctor3.jpg"},
    {"title": "Dr. Karim", "image": "doctor4.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("🏥 Hospital Management"),
        backgroundColor: Colors.teal,
        actions: [
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LoginPage())),
              //child: Text("Login"),
              child: Text("Sign In", style: TextStyle(color: Colors.blue)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterPage())),
              //child: Text("Register"),
              child: Text("Sign Up", style: TextStyle(color: Colors.blue)),
            ),
            
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// 🔹 Top Banner Carousel
            CarouselSlider(
              options: CarouselOptions(
                height: 180,
                autoPlay: true,
                enlargeCenterPage: true,
              ),
              items: bannerImages.map((img) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(img, fit: BoxFit.cover, width: 1000),
                );
              }).toList(),
            ),

            SizedBox(height: 20),

            /// 🔹 Discounted Services
            SectionTitle(title: "💉 Discounted Services"),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: discountedServices.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                return ServiceCard(
                  title: discountedServices[index]["title"]!,
                  image: discountedServices[index]["image"]!,
                );
              },
            ),

            SizedBox(height: 20),

            /// 🔹 Popular Doctors
            SectionTitle(title: "👨‍⚕️ Popular Doctors"),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: popularDoctors.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                return ServiceCard(
                  title: popularDoctors[index]["title"]!,
                  image: popularDoctors[index]["image"]!,
                );
              },
            ),

            SizedBox(height: 20),

            /// 🔹 Bottom Carousel (Promotions)
            SectionTitle(title: "🔥 Health Campaigns"),
            CarouselSlider(
              options: CarouselOptions(
                height: 150,
                autoPlay: true,
                enlargeCenterPage: true,
              ),
              items: [
                "promo1.jpg",
                "promo2.jpg",
                "promo3.jpg",
              ].map((promo) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(promo, fit: BoxFit.cover, width: 1000),
                );
              }).toList(),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

/// Section Title Widget
class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

/// Reusable Card Widget
class ServiceCard extends StatelessWidget {
  final String title;
  final String image;

  const ServiceCard({required this.title, required this.image});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(image,
                  fit: BoxFit.cover, width: double.infinity, height: 100),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(title,
                style: TextStyle(fontWeight: FontWeight.w600),
                textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:hospital_project/provider/AppPaymentProvider.dart';
// import 'package:hospital_project/provider/Appointmentrovider.dart';
// import 'package:hospital_project/provider/DoctorProvider.dart';
// import 'package:hospital_project/provider/PatientProvider.dart';
// import 'package:hospital_project/provider/PrescriptionProvider.dart';
// import 'package:hospital_project/ui/DashboardPage.dart';
// import 'package:provider/provider.dart';

// // void main() {
// //   runApp(HMSApp());
// // }

// void main() {
//   runApp(
//     MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => PatientProvider()),
//         ChangeNotifierProvider(create: (_) => DoctorProvider()),
//         ChangeNotifierProvider(create: (_) => AppointmentProvider()),
//         ChangeNotifierProvider(create: (_) => AppPaymentProvider()),
//         ChangeNotifierProvider(create: (_) => PrescriptionProvider()),
//       ],
//       child: HMSApp(), // Your root widget
//     ),
//   );
// }


// class HMSApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'HMS Dashboard',
//       theme: ThemeData(
//         primarySwatch: Colors.teal,
//         fontFamily: 'Roboto',
//       ),
//       home: DashboardPage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
