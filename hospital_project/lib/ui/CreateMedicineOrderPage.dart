import 'package:flutter/material.dart';
import 'package:hospital_project/model/MedicineOrder.dart';
import 'package:hospital_project/model/MedicineOrderItem.dart';
import 'package:hospital_project/model/Prescription.dart';
import 'package:hospital_project/service/MedicineOrderService.dart';
import 'package:hospital_project/ui/MedicineOrderPaymentPage.dart';

class MedicineOrderPage extends StatefulWidget {
  final Prescription prescription;
  final int patientId;
  const MedicineOrderPage({super.key, required this.prescription, required this.patientId});

  @override
  State<MedicineOrderPage> createState()=>_CreateMedicineOrderPageState();
}

class _CreateMedicineOrderPageState extends State<MedicineOrderPage>{
  final _service = MedicineOrderService();
  final _priceCtrl = <int, TextEditingController>{}; // per line price
  final _qtyCtrl   = <int, TextEditingController>{};

  int computeTotal(){
    int total=0;
    for(int i=0;i<widget.prescription.items.length;i++){
      final q = int.tryParse(_qtyCtrl[i]?.text ?? '0') ?? 0;
      final pr = int.tryParse(_priceCtrl[i]?.text ?? '0') ?? 0;
      total += q*pr;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.prescription.items;
    return Scaffold(
      appBar: AppBar(title: Text("Create Medicine Order")),
      body: ListView(
        padding: EdgeInsets.all(12),
        children: [
          ...List.generate(items.length, (i){
            _qtyCtrl[i] ??= TextEditingController(text: "1");
            _priceCtrl[i] ??= TextEditingController(text: "10");
            final it = items[i];
            return Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(it.medicineName, style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("${it.dose} • ${it.frequency} • ${it.duration}"),
                    Row(
                      children: [
                        Expanded(child: TextField(controller: _qtyCtrl[i], keyboardType: TextInputType.number, decoration: InputDecoration(labelText: "Qty"))),
                        SizedBox(width: 8),
                        Expanded(child: TextField(controller: _priceCtrl[i], keyboardType: TextInputType.number, decoration: InputDecoration(labelText: "Price"))),
                      ],
                    )
                  ],
                ),
              ),
            );
          }),
          SizedBox(height: 8),
          Text("Total: ${computeTotal()}"),
          SizedBox(height: 8),
          ElevatedButton(
            onPressed: () async {
              final orderItems = <MedicineOrderItem>[];
              for(int i=0;i<items.length;i++){
                final name = items[i].medicineName;
                final qty = int.tryParse(_qtyCtrl[i]!.text) ?? 0;
                final price = int.tryParse(_priceCtrl[i]!.text) ?? 0;
                orderItems.add(MedicineOrderItem(medicineName: name, qty: qty, price: price, lineTotal: qty*price));
              }
              final order = MedicineOrder(
                prescriptionId: widget.prescription.id!,
                patientId: widget.patientId,
                totalAmount: orderItems.fold(0,(a,b)=>a+b.lineTotal),
                status: OrderStatus.PENDING,
                items: orderItems,
              );
              final created = await _service.create(order);
              if(!mounted) return;
              Navigator.pushReplacement(context, MaterialPageRoute(
                builder: (_)=>MedicineOrderPaymentPage(order: created, patientId: widget.patientId)));
            },
            child: Text("Create Order"),
          )
        ],
      ),
    );
  }
}
