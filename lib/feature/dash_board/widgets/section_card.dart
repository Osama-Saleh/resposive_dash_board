import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/income.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/my_cards_pages.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/transaction_history.dart';

class SectionCard extends StatelessWidget {
  const SectionCard({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('My Card', style: AppTextStyles.styleSemiBold20(context)),
          SizedBox(height: 10),
          MyCardsPages(),
          Divider(color: Colors.grey.shade300, height: 30),
          TransactionHistory(),
          SizedBox(height: 10),
          width >= 1200 ? Expanded(child: Income()) : Income(),
        ],
      ),
    );
  }
}
