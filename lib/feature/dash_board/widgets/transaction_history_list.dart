import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/transaction_history_model.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/transaction_history_item.dart';

class TransactionHistoryList extends StatelessWidget {
  TransactionHistoryList({super.key});
  final List<TransactionHistoryModel> transactionHistoryModel = [
    TransactionHistoryModel(
      title: 'Cash Withdrawal',
      subTitle: '13 Apr, 2022 ',
      price: r'$20,129',
      isWithdraw: true,
    ),
    TransactionHistoryModel(
      title: 'Landing Page project',
      subTitle: '13 Apr, 2022 ',
      price: r'$20,129',
      isWithdraw: false,
    ),
    TransactionHistoryModel(
      title: 'Juni Mobile App project',
      subTitle: '13 Apr, 2022 ',
      price: r'$20,129',
      isWithdraw: false,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: transactionHistoryModel.length,
      itemBuilder: (context, index) {
        return TransactionHistoryItem(model: transactionHistoryModel[index]);
      },
    );
  }
}
