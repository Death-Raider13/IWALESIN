class UserModel {
  final String id;
  final String name;
  final String cardNumber;
  final String phoneNumber;
  final String? profilePicture;
  final double totalSavings;
  final double totalShares;
  final double currentLoan;
  final double loanRepaid;
  final double loanRemaining;

  UserModel({
    required this.id,
    required this.name,
    required this.cardNumber,
    required this.phoneNumber,
    this.profilePicture,
    required this.totalSavings,
    required this.totalShares,
    required this.currentLoan,
    required this.loanRepaid,
    required this.loanRemaining,
  });
}
