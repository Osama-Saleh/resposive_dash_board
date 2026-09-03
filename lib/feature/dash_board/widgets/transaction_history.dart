import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/transaction_history_list.dart';

class TransactionHistory extends StatelessWidget {
  const TransactionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Transaction History', style: AppTextStyles.styleSemiBold20(context)),
            Text(
              'See all',
              style: AppTextStyles.styleMedium16(context).copyWith(
                color: Color(0xff4EB7F2),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          '13 April 2022',
          style: AppTextStyles.styleMedium16(context).copyWith(color: Color(0xff666666)),
        ),
        TransactionHistoryList(),
      ],
    );
  }
}
