import 'package:hospital_project/model/MedicineOrderItem.dart';

enum OrderStatus { PENDING, PAID, DELIVERED, CANCELLED }
class MedicineOrder {
  final int? id;
  final int prescriptionId, patientId, totalAmount;
  final OrderStatus status;
  final DateTime? createdAt;
  final List<MedicineOrderItem> items;

  MedicineOrder({this.id, 
  required this.prescriptionId, 
  required this.patientId, 
  required this.totalAmount, 
  required this.status, 
  this.createdAt, 
  this.items=const []
  });

  factory MedicineOrder.fromJson(Map<String,dynamic> j)=>MedicineOrder(
    id:j['id'], 
    prescriptionId:j['prescriptionId'], 
    patientId:j['patientId'],
    totalAmount:j['totalAmount'], 
    status:OrderStatus.values.firstWhere((e)=>e.name==j['status']),
    createdAt:j['createdAt']!=null?DateTime.parse(j['createdAt']):null,
    items:(j['items'] as List? ?? []).map((e)=>MedicineOrderItem.fromJson(e)).toList()
    
    );


  Map<String,dynamic> toJson()=>{
    "id":id,
    "prescriptionId":prescriptionId,
    "patientId":patientId,
    "totalAmount":totalAmount,
    "status":status.name,
    "items":items.map((e)=>e.toJson()).toList()};
}