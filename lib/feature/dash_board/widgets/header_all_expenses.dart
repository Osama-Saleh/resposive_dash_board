import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';

class HeaderAllExpenses extends StatelessWidget {
  const HeaderAllExpenses({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('All Expenses', style: AppTextStyles.styleSemiBold20(context)),
        Spacer(),
        Container(
          decoration: BoxDecoration(
            border: BoxBorder.all(color: Color(0xFFF1F1F1)),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.all(12),
          child: Row(
            spacing: 10,
            children: [
              Text('Monthly', style: AppTextStyles.styleMedium16(context)),
              Transform.rotate(
                angle: 4.7,
                child: Icon(Icons.arrow_back_ios_new_rounded),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
