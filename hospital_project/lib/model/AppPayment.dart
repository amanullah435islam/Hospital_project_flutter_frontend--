enum PaymentMethod {
CASH, CARD, MOBILE
}


class AppPayment {
  final int? id;
  final int? paymentCode;
  final int? patientId;
  final String? patientName;
  final DateTime? paymentDate;
  final int? amount;
  final PaymentMethod? paymentMethod;
  final String? mobileNumber;
  final String? transactionId;
  final String? cardNumber;
  final String? cardExpiry;

  AppPayment({
    this.id,
    this.paymentCode,
    this.patientId,
    this.patientName,
    this.paymentDate,
    this.amount,
    this.paymentMethod,
    this.mobileNumber,
    this.transactionId,
    this.cardNumber,
    this.cardExpiry,
  });

  factory AppPayment.fromJson(Map<String, dynamic> json) {
    return AppPayment(
      id: json['id'],
      paymentCode: json['paymentCode'],
      patientId: json['patientId'],
      patientName: json['patientName'],
      paymentDate: json['paymentDate'] != null
          ? DateTime.parse(json['paymentDate'])
          : null,
      amount: json['amount'],
      paymentMethod: json['paymentMethod'] != null
          ? PaymentMethod.values.firstWhere(
              (e) => e.toString().split('.').last == json['paymentMethod'])
          : null,
      mobileNumber: json['mobileNumber'],
      transactionId: json['transactionId'],
      cardNumber: json['cardNumber'],
      cardExpiry: json['cardExpiry'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'paymentCode': paymentCode,
      'patientId': patientId,
      'patientName': patientName,
      'paymentDate': paymentDate?.toIso8601String(),
      'amount': amount,
      'paymentMethod': paymentMethod?.toString().split('.').last,
      'mobileNumber': mobileNumber,
      'transactionId': transactionId,
      'cardNumber': cardNumber,
      'cardExpiry': cardExpiry,
    };
  }
}
