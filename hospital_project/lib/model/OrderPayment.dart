import 'package:hospital_project/model/AppPayment.dart';

enum PaymentMethod { CASH, CARD, MOBILE }
class OrderPayment {
  final int? id;
  final int orderId, patientId, amount;
  final PaymentMethod method;
  final String? mobileNumber, transactionId, cardNumber, cardExpiry;
  final DateTime? paidAt;

  OrderPayment({this.id, 
  required this.orderId, 
  required this.patientId, 
  required this.amount, 
  required this.method, 
  this.mobileNumber, 
  this.transactionId, 
  this.cardNumber, 
  this.cardExpiry, 
  this.paidAt
  });

  factory OrderPayment.fromJson(Map<String,dynamic> j)=>OrderPayment(
    id:j['id'], 
    orderId:j['orderId'], 
    patientId:j['patientId'],
    amount:j['amount'],
    method:PaymentMethod.values.firstWhere((e)=>e.name==j['method']),
    mobileNumber:j['mobileNumber'], 
    transactionId:j['transactionId'], 
    cardNumber:j['cardNumber'], cardExpiry:j['cardExpiry'],
    paidAt:j['paidAt']!=null?DateTime.parse(j['paidAt']):null
    );

  Map<String,dynamic> toJson()=>{
    "id":id,
    "orderId":orderId,
    "patientId":patientId,
    "amount":amount,
    "method":method.name,
    "mobileNumber":mobileNumber,
    "transactionId":transactionId,
    "cardNumber":cardNumber,
    "cardExpiry":cardExpiry
    };
}