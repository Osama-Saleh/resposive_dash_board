import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/transaction_history_model.dart';

class TransactionHistoryItem extends StatelessWidget {
  const TransactionHistoryItem({super.key, required this.model});
  final TransactionHistoryModel model;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Color(0xffFAFAFA),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

      child: ListTile(
        title: Text(model.title, style: AppTextStyles.styleSemiBold16(context)),
        subtitle: Text(
          model.subTitle,
          style: AppTextStyles.styleRegular16(context).copyWith(
            color: Color(0xffAAAAAA),
          ),
        ),
        trailing: Text(
          model.price,
          style: AppTextStyles.styleSemiBold20(context).copyWith(
            color: model.isWithdraw ? Color(0xffF3735E) : Color(0xff7DD97B),
          ),
        ),
      ),
    );
  }
}
