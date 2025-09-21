import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';


class ReportPage extends StatefulWidget {
  @override
  _ReportPageState createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  // Dummy Data
  List<Map<String, dynamic>> reportData = [
    {"date": "2025-08-01", "type": "Appointment", "amount": 500, "doctor": "Dr. A"},
    {"date": "2025-08-02", "type": "Pharmacy", "amount": 1200, "doctor": "N/A"},
    {"date": "2025-08-03", "type": "Expense", "amount": 800, "doctor": "N/A"},
    {"date": "2025-08-04", "type": "Appointment", "amount": 300, "doctor": "Dr. B"},
    {"date": "2025-08-05", "type": "Appointment", "amount": 700, "doctor": "Dr. A"},
  ];

  // Filter
  String? selectedReportType;
  DateTimeRange? selectedDateRange;

  // Total Calculations
  int get totalRevenue => reportData
      .where((item) => item["type"] != "Expense")
      .map((item) => item["amount"] as int)
      .fold(0, (a, b) => a + b);

  int get totalExpense => reportData
      .where((item) => item["type"] == "Expense")
      .map((item) => item["amount"] as int)
      .fold(0, (a, b) => a + b);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Reports Module")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Filter Form
            Card(
              elevation: 3,
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: selectedReportType,
                            hint: Text("Select Report Type"),
                            items: ["Appointment", "Pharmacy", "Expense"]
                                .map((e) =>
                                    DropdownMenuItem(value: e, child: Text(e)))
                                .toList(),
                            onChanged: (val) {
                              setState(() {
                                selectedReportType = val;
                              });
                            },
                          ),
                        ),
                        SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () async {
                            DateTimeRange? picked = await showDateRangePicker(
                              context: context,
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2030),
                            );
                            if (picked != null) {
                              setState(() {
                                selectedDateRange = picked;
                              });
                            }
                          },
                          child: Text("Pick Date Range"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // 🔹 Summary Cards
            Row(
              children: [
                Expanded(
                  child: Card(
                    color: Colors.green.shade100,
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text("Total Revenue",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text("\$${totalRevenue}",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Card(
                    color: Colors.red.shade100,
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text("Total Expense",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text("\$${totalExpense}",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            // 🔹 Charts
            Text("Reports Overview", style: TextStyle(fontSize: 18)),
            SizedBox(height: 200, child: _buildBarChart()),
            SizedBox(height: 200, child: _buildPieChart()),
            SizedBox(height: 20),

            // 🔹 Data Table
            Text("Detailed Report", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            DataTable(
              border: TableBorder.all(),
              columns: [
                DataColumn(label: Text("Date")),
                DataColumn(label: Text("Type")),
                DataColumn(label: Text("Doctor")),
                DataColumn(label: Text("Amount")),
              ],
              rows: reportData
                  .map(
                    (item) => DataRow(
                      cells: [
                        DataCell(Text(item["date"])),
                        DataCell(Text(item["type"])),
                        DataCell(Text(item["doctor"])),
                        DataCell(Text("\$${item["amount"]}")),
                      ],
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  // Bar Chart
  Widget _buildBarChart() {
    return BarChart(
      BarChartData(
        titlesData: FlTitlesData(show: true),
        borderData: FlBorderData(show: false),
        barGroups: [
          BarChartGroupData(
              x: 1, barRods: [BarChartRodData(toY: totalRevenue.toDouble())]),
          BarChartGroupData(
              x: 2, barRods: [BarChartRodData(toY: totalExpense.toDouble())]),
        ],
      ),
    );
  }

  // Pie Chart
  Widget _buildPieChart() {
    return PieChart(
      PieChartData(sections: [
        PieChartSectionData(
            value: totalRevenue.toDouble(),
            color: Colors.green,
            title: "Revenue"),
        PieChartSectionData(
            value: totalExpense.toDouble(),
            color: Colors.red,
            title: "Expense"),
      ]),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';

// class ReportPage extends StatelessWidget {
//   ReportPage({super.key});

//   // Dummy data
//   final double totalRevenue = 120000;
//   final double totalExpense = 80000;

//   final List<Map<String, dynamic>> revenueDetails = [
//     {'source': 'Appointments', 'amount': 50000},
//     {'source': 'Diagnostics', 'amount': 40000},
//     {'source': 'Pharmacy', 'amount': 30000},
//   ];

//   final List<Map<String, dynamic>> expenseDetails = [
//     {'category': 'Doctors Salary', 'amount': 40000},
//     {'category': 'Staff Salary', 'amount': 20000},
//     {'category': 'Medicines', 'amount': 10000},
//     {'category': 'Other', 'amount': 10000},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("📊 Hospital Reports"),
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.teal, Colors.blueAccent],
//             ),
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // Cards
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _buildStatCard("Total Revenue", totalRevenue, Colors.green),
//                 _buildStatCard("Total Expense", totalExpense, Colors.red),
//               ],
//             ),
//             SizedBox(height: 20),

//             // Bar Chart
//             Card(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12)),
//               elevation: 4,
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   children: [
//                     Text("Revenue vs Expense (Bar Chart)",
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold, fontSize: 16)),
//                     SizedBox(height: 200,
//                       child: BarChart(
//                         BarChartData(
//                           borderData: FlBorderData(show: false),
//                           titlesData: FlTitlesData(
//                             leftTitles: AxisTitles(
//                               sideTitles: SideTitles(showTitles: true),
//                             ),
//                             bottomTitles: AxisTitles(
//                               sideTitles: SideTitles(
//                                 showTitles: true,
//                                 getTitlesWidget: (value, meta) {
//                                   if (value.toInt() == 0)
//                                     return Text("Revenue");
//                                   else
//                                     return Text("Expense");
//                                 },
//                               ),
//                             ),
//                           ),
//                           barGroups: [
//                             BarChartGroupData(
//                               x: 0,
//                               barRods: [
//                                 BarChartRodData(toY: totalRevenue, color: Colors.green)
//                               ],
//                             ),
//                             BarChartGroupData(
//                               x: 1,
//                               barRods: [
//                                 BarChartRodData(toY: totalExpense, color: Colors.red)
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),

//             // Pie Chart
//             Card(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12)),
//               elevation: 4,
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   children: [
//                     Text("Revenue vs Expense (Pie Chart)",
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold, fontSize: 16)),
//                     SizedBox(height: 200,
//                       child: PieChart(
//                         PieChartData(sections: [
//                           PieChartSectionData(
//                             value: totalRevenue,
//                             color: Colors.green,
//                             title: "Revenue",
//                             radius: 60,
//                             titleStyle: TextStyle(color: Colors.white),
//                           ),
//                           PieChartSectionData(
//                             value: totalExpense,
//                             color: Colors.red,
//                             title: "Expense",
//                             radius: 60,
//                             titleStyle: TextStyle(color: Colors.white),
//                           ),
//                         ]),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),

//             // Revenue Table
//             Card(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12)),
//               elevation: 4,
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Revenue Details",
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold, fontSize: 16)),
//                     DataTable(
//                       columns: [
//                         DataColumn(label: Text("Source")),
//                         DataColumn(label: Text("Amount")),
//                       ],
//                       rows: revenueDetails
//                           .map((data) => DataRow(cells: [
//                                 DataCell(Text(data['source'])),
//                                 DataCell(Text("\$${data['amount']}")),
//                               ]))
//                           .toList(),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),

//             // Expense Table
//             Card(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12)),
//               elevation: 4,
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Expense Details",
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold, fontSize: 16)),
//                     DataTable(
//                       columns: [
//                         DataColumn(label: Text("Category")),
//                         DataColumn(label: Text("Amount")),
//                       ],
//                       rows: expenseDetails
//                           .map((data) => DataRow(cells: [
//                                 DataCell(Text(data['category'])),
//                                 DataCell(Text("\$${data['amount']}")),
//                               ]))
//                           .toList(),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Card builder
//   Widget _buildStatCard(String title, double value, Color color) {
//     return Expanded(
//       child: Card(
//         shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         elevation: 4,
//         child: Container(
//           height: 100,
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [color.withOpacity(0.7), color],
//             ),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(title,
//                   style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//               Spacer(),
//               Text("\$${value.toStringAsFixed(2)}",
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';

// class ReportPage extends StatelessWidget {
//    ReportPage({super.key});

//   // Dummy data
//   final double totalRevenue = 50000;
//   final double totalExpense = 30000;

//   final Map<String, double> monthlyRevenue = {
//     'Jan': 4000,
//     'Feb': 5000,
//     'Mar': 4500,
//     'Apr': 6000,
//     'May': 7000,
//     'Jun': 6500,
//   };

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('📊 Admin Reports'),
//         backgroundColor: Colors.teal,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Revenue & Expense Card
//             Card(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12)),
//               elevation: 4,
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text('Revenue vs Expense',
//                         style: TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.bold)),
//                     const SizedBox(height: 20),
//                     SizedBox(height: 200, child: _buildBarChart()),
//                     const SizedBox(height: 20),
//                     SizedBox(height: 200, child: _buildPieChart()),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),

//             // Monthly Revenue Table/Card
//             Text('Monthly Revenue', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 10),
//             ...monthlyRevenue.entries.map((entry) => Card(
//                   color: Colors.teal.shade50,
//                   elevation: 2,
//                   child: ListTile(
//                     leading: CircleAvatar(
//                       backgroundColor: Colors.teal,
//                       child: Text(entry.key.substring(0, 1),
//                           style: TextStyle(color: Colors.white)),
//                     ),
//                     title: Text('${entry.key}'),
//                     trailing: Text('\$${entry.value.toStringAsFixed(2)}'),
//                   ),
//                 )),
//           ],
//         ),
//       ),
//     );
//   }

//   // Bar Chart
//   Widget _buildBarChart() {
//     return BarChart(
//       BarChartData(
//         maxY: totalRevenue > totalExpense ? totalRevenue + 10000 : totalExpense + 10000,
//         titlesData: FlTitlesData(
//           bottomTitles: AxisTitles(
//             sideTitles: SideTitles(
//               showTitles: true,
//               getTitlesWidget: (value, meta) {
//                 switch (value.toInt()) {
//                   case 1:
//                     return const Text('Revenue');
//                   case 2:
//                     return const Text('Expense');
//                   default:
//                     return const Text('');
//                 }
//               },
//             ),
//           ),
//           leftTitles: AxisTitles(
//               sideTitles: SideTitles(
//                   showTitles: true, interval: 10000, reservedSize: 40)),
//         ),
//         borderData: FlBorderData(show: false),
//         barGroups: [
//           BarChartGroupData(
//             x: 1,
//             barRods: [BarChartRodData(toY: totalRevenue, color: Colors.green)],
//           ),
//           BarChartGroupData(
//             x: 2,
//             barRods: [BarChartRodData(toY: totalExpense, color: Colors.red)],
//           ),
//         ],
//       ),
//     );
//   }

//   // Pie Chart
//   Widget _buildPieChart() {
//     return PieChart(
//       PieChartData(
//         sections: [
//           PieChartSectionData(
//             value: totalRevenue,
//             color: Colors.green,
//             title: "Revenue",
//             radius: 60,
//             titleStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//           ),
//           PieChartSectionData(
//             value: totalExpense,
//             color: Colors.red,
//             title: "Expense",
//             radius: 60,
//             titleStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }
// }
