class TransactionHistoryModel {
  final String title;
  final String subTitle;
  final String price;
  final bool isWithdraw;

  const TransactionHistoryModel({
    required this.title,
    required this.subTitle,
    required this.price,
    required this.isWithdraw,
  });
}
