import 'dart:convert';

import 'package:hospital_project/model/MedicineOrder.dart';
import 'package:http/http.dart' as http;

class MedicineOrderService {
  final String base = "http://localhost:8080/api";

  Future<MedicineOrder> create(MedicineOrder o) async {
    final res = await http.post(Uri.parse("$base/medicine-orders"),
      headers: {"Content-Type":"application/json"},
      body: json.encode(o.toJson()));
    if(res.statusCode==200||res.statusCode==201){
      return MedicineOrder.fromJson(json.decode(res.body));
    }
    throw Exception("Failed to create order");
  }

  Future<List<MedicineOrder>> list(int patientId) async {
    final res = await http.get(Uri.parse("$base/medicine-orders?patientId=$patientId"));
    if(res.statusCode==200){
      final List data = json.decode(res.body);
      return data.map((e)=>MedicineOrder.fromJson(e)).toList();
    }
    throw Exception("Failed to load orders");
  }
}