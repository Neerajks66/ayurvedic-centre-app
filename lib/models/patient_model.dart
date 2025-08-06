class PatientModel {
  final String? name;
  final String? phone;
  final String? email;
  final double? totalAmount;

  PatientModel({this.name, this.phone, this.email, this.totalAmount});

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      name: json['name'],
      phone: json['phone'],
      email: json['email'],
      totalAmount: double.tryParse(json['total_amount'].toString()) ?? 0.0,
    );
  }
}
