
class PrescriptionItem {
  final int? id;
  final String medicineCode, 
  medicineName, 
  dose, 
  frequency, 
  duration;

  
  PrescriptionItem({
    this.id, 
    required this.medicineCode, 
    required this.medicineName, 
    required this.dose, 
    required this.frequency, 
    required this.duration
    });

  factory PrescriptionItem.fromJson(Map<String,dynamic> j)=>PrescriptionItem(
    id:j['id'], 
    medicineCode:j['medicineCode']??'', 
    medicineName:j['medicineName']??'',
    dose:j['dose']??'', 
    frequency:j['frequency']??'', 
    duration:j['duration']??'');

    Map<String,dynamic> toJson()=>{
      "id":id,
      "medicineCode":medicineCode,
      "medicineName":medicineName,
      "dose":dose,
      "frequency":frequency,
      "duration":duration};
}



