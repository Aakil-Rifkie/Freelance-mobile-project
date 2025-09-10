// Define the Payslip model
class Payslip {
  final int id;
  final String description;
  final String sign;
  final String amount;
  final String notes;

  Payslip({
    required this.id,
    required this.description,
    required this.sign,
    required this.amount,
    required this.notes,
  });

  // Factory constructor to parse JSON
  factory Payslip.fromJson(Map<String, dynamic> json) {
    return Payslip(
      id: json['id'] ?? 0,
      description: json['description'] ?? '',
      sign: json['sign'] ?? '',
      amount: json['amount'] ?? '',
      notes: json['notes'] ?? '',
    );
  }
}