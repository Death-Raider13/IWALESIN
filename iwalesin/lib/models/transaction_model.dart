class TransactionModel {
  final String id;
  final String type; // savings, loan, repayment, shares
  final double amount;
  final DateTime date;
  final String description;
  final String status; // completed, pending, failed

  TransactionModel({
    required this.id,
    required this.type,
    required this.amount,
    required this.date,
    required this.description,
    required this.status,
  });
}
