import 'package:flutter/material.dart';
import 'package:hospital_project/model/MedicineOrder.dart';
import 'package:hospital_project/model/OrderPayment.dart';
import 'package:hospital_project/service/OrderPaymentService.dart';

class MedicineOrderPaymentPage extends StatefulWidget {
  final MedicineOrder order;
  final int patientId;
  const MedicineOrderPaymentPage({super.key, required this.order, required this.patientId});

  @override
  State<MedicineOrderPaymentPage> createState()=>_MedicineOrderPaymentPageState();
}

class _MedicineOrderPaymentPageState extends State<MedicineOrderPaymentPage>{
  final _service = OrderPaymentService();
  PaymentMethod? _method;
  final mobCtrl = TextEditingController();
  final txnCtrl = TextEditingController();
  final cardCtrl = TextEditingController();
  final expCtrl  = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pay Order #${widget.order.id}")),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text("Amount: ${widget.order.totalAmount}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          DropdownButtonFormField<PaymentMethod>(
            value: _method,
            items: PaymentMethod.values.map((e)=>DropdownMenuItem(value:e, child: Text(e.name))).toList(),
            onChanged: (v)=>setState(()=>_method=v),
            decoration: InputDecoration(labelText: "Payment Method"),
          ),
          if(_method==PaymentMethod.MOBILE)...[
            // TextField(controller: mobCtrl, decoration: InputDecoration(labelText: "Mobile Number")),
            // TextField(controller: txnCtrl, decoration: InputDecoration(labelText: "Transaction ID")),
           TextFormField(
          controller: mobCtrl,
          decoration: InputDecoration(labelText: "Mobile Number"),
          validator: (val) => val!.isEmpty ? "Enter mobile number" : null,
        ),
        TextFormField(
          controller: txnCtrl,
          decoration: InputDecoration(labelText: "Transaction ID"),
          validator: (val) => val!.isEmpty ? "Enter transaction ID" : null,
        ),
          ],
          if(_method==PaymentMethod.CARD)...[
            TextField(controller: cardCtrl, decoration: InputDecoration(labelText: "Card Number")),
            TextField(controller: expCtrl, decoration: InputDecoration(labelText: "Expiry (MM/YY)")),
          ],
          SizedBox(height: 12),
          ElevatedButton(
         onPressed: () async {
              // 1. Null check for method
             if (_method == null) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text("Select payment method")));
                return;
              }

              // 2. Local final variable for non-nullable promotion
              final PaymentMethod selectedMethod = _method!; // non-nullable

              final pay = OrderPayment(
                orderId: widget.order.id!,
                patientId: widget.patientId,
                amount: widget.order.totalAmount,
                method: selectedMethod!, // non-nullable now
                mobileNumber: mobCtrl.text.isEmpty ? null : mobCtrl.text,
                transactionId: txnCtrl.text.isEmpty ? null : txnCtrl.text,
                cardNumber: cardCtrl.text.isEmpty ? null : cardCtrl.text,
                cardExpiry: expCtrl.text.isEmpty ? null : expCtrl.text,
              );

              await _service.pay(pay);

              if (!mounted) return;
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text("Payment successful")));
              Navigator.pop(context);
            },

            child: Text("Pay Now"),
          )
        ],
      ),
    );
  }
}
