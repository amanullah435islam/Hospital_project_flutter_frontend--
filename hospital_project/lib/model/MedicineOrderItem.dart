class MedicineOrderItem {
  final int? id;
  final String medicineName;
  final int qty, price, lineTotal;
  MedicineOrderItem({this.id, required this.medicineName, required this.qty, required this.price, required this.lineTotal});

  factory MedicineOrderItem.fromJson(Map<String,dynamic> j)=>MedicineOrderItem(
    id:j['id'], medicineName:j['medicineName'], qty:j['qty'], price:j['price'], lineTotal:j['lineTotal']);
  Map<String,dynamic> toJson()=>{"id":id,"medicineName":medicineName,"qty":qty,"price":price,"lineTotal":lineTotal};
}