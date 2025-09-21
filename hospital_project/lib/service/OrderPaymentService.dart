import 'dart:convert';

import 'package:hospital_project/model/OrderPayment.dart';
import 'package:http/http.dart' as http;

class OrderPaymentService {
  final String base = "http://localhost:8080/api";
  Future<OrderPayment> pay(OrderPayment p) async {
    final res = await http.post(Uri.parse("$base/order-payments"),
      headers: {"Content-Type":"application/json"},
      body: json.encode(p.toJson()));
    if(res.statusCode==200||res.statusCode==201){
      return OrderPayment.fromJson(json.decode(res.body));
    }
    throw Exception("Payment failed");
  }
}