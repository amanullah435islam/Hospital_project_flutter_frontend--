import 'dart:convert';

import 'package:hospital_project/model/AppPayment.dart';
import 'package:http/http.dart' as http;

class AppPaymentService {

  final String baseUrl = 'http://localhost:8080/api/appPayment/all';

  Future<List<AppPayment>> getAppPayments() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((payment) => AppPayment.fromJson(payment)).toList();
    } else {
      throw Exception('Failed to load payments');
    }
  }
  

Future<AppPayment> createAppoPayment(AppPayment payment) async {
  final String createUrl = 'http://localhost:8080/api/appPayment/save';

  final response = await http.post(
    Uri.parse(createUrl),
    headers: {'Content-Type': 'application/json'},
    body: json.encode(payment.toJson()),
  );

  if (response.statusCode == 200 || response.statusCode == 201) {
    return AppPayment.fromJson(json.decode(response.body));
  } else {
    throw Exception('Failed to create payment: ${response.statusCode}');
  }
}

}
