import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/all_expenses_item_model.dart';

class AllExpensesItem extends StatelessWidget {
  const AllExpensesItem({
    super.key,
    required this.expensesItemModel,
    this.titleColor,
    this.dateColor,
    this.priceColor,
  });
  final AllExpensesItemModel expensesItemModel;
  final Color? titleColor;
  final Color? dateColor;
  final Color? priceColor;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 12),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            expensesItemModel.title,
            style: AppTextStyles.styleSemiBold16(
              context,
            ).copyWith(color: titleColor),
          ),
        ),
        SizedBox(height: 12),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            expensesItemModel.date,
            style: AppTextStyles.styleRegular14(
              context,
            ).copyWith(color: dateColor),
          ),
        ),
        SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            expensesItemModel.price,
            style: AppTextStyles.styleSemiBold24(
              context,
            ).copyWith(color: priceColor),
          ),
        ),
      ],
    );
  }
}
