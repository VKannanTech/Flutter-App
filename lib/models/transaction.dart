class Transaction {
  final String id;
  final String name;
  final double amount;
  final String date;
  String status;

  Transaction({
    required this.id,
    required this.name,
    required this.amount,
    required this.date,
    required this.status,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      name: json['name'],
      amount: json['amount'].toDouble(),
      date: json['date'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'amount': amount,
      'date': date,
      'status': status,
    };
  }
}