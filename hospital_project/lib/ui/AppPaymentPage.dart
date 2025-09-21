import 'package:flutter/material.dart';
import 'package:hospital_project/model/AppPayment.dart';
import 'package:hospital_project/model/Patient.dart';
import 'package:hospital_project/provider/AppPaymentProvider.dart';
import 'package:provider/provider.dart';

class AppPaymentPage extends StatefulWidget {

    final Patient patient;

  const AppPaymentPage({
    Key? key,
    required this.patient,
  }) : super(key: key);


  @override
  _AppPaymentPageState createState() => _AppPaymentPageState();
}

class _AppPaymentPageState extends State<AppPaymentPage> {
  final _formKey = GlobalKey<FormState>();

  final paymentCodeController = TextEditingController();
  final amountController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final transactionIdController = TextEditingController();
  final cardNumberController = TextEditingController();
  final cardExpiryController = TextEditingController();

  int? selectedPatientId;
  String? selectedPaymentMethod;
  DateTime? paymentDate;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<AppPaymentProvider>().fetchPatients();
      context.read<AppPaymentProvider>().fetchAppPayments();
    });
  }

  void resetForm() {
    _formKey.currentState?.reset();
    paymentCodeController.clear();
    amountController.clear();
    mobileNumberController.clear();
    transactionIdController.clear();
    cardNumberController.clear();
    cardExpiryController.clear();
    selectedPatientId = null;
    selectedPaymentMethod = null;
    paymentDate = null;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppPaymentProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          appBar: AppBar(title: Text("Payment Form")),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ===== Payment Form =====
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: paymentCodeController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(labelText: "Payment Code"),
                        validator: (value) => value!.isEmpty ? "Required" : null,
                      ),

                      DropdownButtonFormField<int>(
                        value: selectedPatientId,
                        decoration: InputDecoration(labelText: "Choose Patient"),
                        onChanged: (val) => setState(() => selectedPatientId = val),
                        items: provider.patients.map((Patient p) {
                          return DropdownMenuItem(
                            value: p.id,
                            child: Text(p.patientName ?? ''),
                          );
                        }).toList(),
                        validator: (value) => value == null ? "Select patient" : null,
                      ),

                      InkWell(
                        onTap: () async {
                          DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2030),
                          );
                          if (picked != null) setState(() => paymentDate = picked);
                        },
                        child: InputDecorator(
                          decoration: InputDecoration(labelText: "Payment Date"),
                          child: Text(paymentDate == null
                              ? "Select Date"
                              : "${paymentDate!.toLocal()}".split(' ')[0]),
                        ),
                      ),

                      TextFormField(
                        controller: amountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(labelText: "Amount"),
                        validator: (value) => value!.isEmpty ? "Required" : null,
                      ),

                      DropdownButtonFormField<String>(
                        value: selectedPaymentMethod,
                        hint: Text("Payment Method"),
                        onChanged: (value) => setState(() => selectedPaymentMethod = value),
                        items: ["CASH", "CARD", "MOBILE"]
                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        validator: (value) => value == null ? "Select payment method" : null,
                      ),

                      if (selectedPaymentMethod == "MOBILE") ...[
                        TextFormField(
                          controller: mobileNumberController,
                          decoration: InputDecoration(labelText: "Mobile Number"),
                          keyboardType: TextInputType.phone,
                          validator: (value) => value!.isEmpty ? "Enter mobile number" : null,
                        ),
                        TextFormField(
                          controller: transactionIdController,
                          decoration: InputDecoration(labelText: "Transaction ID"),
                          validator: (value) => value!.isEmpty ? "Enter transaction ID" : null,
                        ),
                      ],

                      if (selectedPaymentMethod == "CARD") ...[
                        TextFormField(
                          controller: cardNumberController,
                          decoration: InputDecoration(labelText: "Card Number"),
                          keyboardType: TextInputType.number,
                          validator: (value) => value!.isEmpty ? "Enter card number" : null,
                        ),
                        TextFormField(
                          controller: cardExpiryController,
                          decoration: InputDecoration(labelText: "Expiry Date"),
                          keyboardType: TextInputType.datetime,
                        ),
                      ],

                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                final patientObj = provider.patients
                                    .firstWhere((p) => p.id == selectedPatientId);

                                PaymentMethod? method;
                                if (selectedPaymentMethod == "CASH") method = PaymentMethod.CASH;
                                else if (selectedPaymentMethod == "CARD") method = PaymentMethod.CARD;
                                else if (selectedPaymentMethod == "MOBILE") method = PaymentMethod.MOBILE;

                                final newPayment = AppPayment(
                                  paymentCode: int.tryParse(paymentCodeController.text),
                                  patientId: selectedPatientId,
                                  patientName: patientObj.patientName,
                                  paymentDate: paymentDate,
                                  amount: int.tryParse(amountController.text),
                                  paymentMethod: method,
                                  mobileNumber: mobileNumberController.text,
                                  transactionId: transactionIdController.text,
                                  cardNumber: cardNumberController.text,
                                  cardExpiry: cardExpiryController.text,
                                );

                                await provider.addPayment(newPayment);
                                resetForm();
                              }
                            },
                            child: Text("Save"),
                          ),
                          SizedBox(width: 10),
                          OutlinedButton(
                            onPressed: resetForm,
                            child: Text("Cancel"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                // ===== Payment Table =====
                Text(
                  "Payment Details",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text("ID")),
                      DataColumn(label: Text("Payment Code")),
                      DataColumn(label: Text("Patient Name")),
                      DataColumn(label: Text("Payment Date")),
                      DataColumn(label: Text("Amount")),
                      DataColumn(label: Text("Method")),
                    ],
                    rows: provider.payments.map((p) {
                      return DataRow(cells: [
                        DataCell(Text(p.id?.toString() ?? '')),
                        DataCell(Text(p.paymentCode?.toString() ?? '')),
                        DataCell(Text(p.patientName ?? '')),
                        DataCell(Text(
                            p.paymentDate != null ? "${p.paymentDate!.toLocal()}".split(' ')[0] : '')),
                        DataCell(Text(p.amount?.toString() ?? '')),
                        DataCell(Text(p.paymentMethod?.name ?? '')),
                      ]);
                    }).toList(),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

