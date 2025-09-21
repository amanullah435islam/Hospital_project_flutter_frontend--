import 'package:flutter/material.dart';

class AccountsPage extends StatelessWidget {
  final List<Map<String, dynamic>> accounts = [
    {
      'id': 1,
      'type': 'Appointment Fee',
      'amount': 500,
      'date': '2025-08-01',
      'status': 'Received',
    },
    {
      'id': 2,
      'type': 'Diagnostic Test',
      'amount': 1200,
      'date': '2025-08-02',
      'status': 'Received',
    },
    {
      'id': 3,
      'type': 'Doctor Payment',
      'amount': -800,
      'date': '2025-08-03',
      'status': 'Paid',
    },
    {
      'id': 4,
      'type': 'Medicine Sales',
      'amount': 1500,
      'date': '2025-08-04',
      'status': 'Received',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Accounts Dashboard"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: accounts.length,
          itemBuilder: (context, index) {
            final account = accounts[index];
            return Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              elevation: 5,
              margin: EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: account['amount'] > 0
                      ? Colors.green
                      : Colors.red,
                  child: Icon(
                    account['amount'] > 0 ? Icons.arrow_downward : Icons.arrow_upward,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  account['type'],
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Date: ${account['date']} | Status: ${account['status']}"),
                trailing: Text(
                  "${account['amount']} BDT",
                  style: TextStyle(
                    fontSize: 16,
                    color: account['amount'] > 0 ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        child: Icon(Icons.add),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Add New Transaction")),
          );
        },
      ),
    );
  }
}
