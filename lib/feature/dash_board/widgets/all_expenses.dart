import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/all_expenses_item_model.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/all_expenses_item.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/all_expenses_item_header.dart';

class AllExpenses extends StatelessWidget {
  const AllExpenses({
    super.key,
    required this.expensesItemModel,
    required this.isActive,
  });
  final AllExpensesItemModel expensesItemModel;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return isActive
        ? ActivExpensesItem(expensesItemModel: expensesItemModel)
        : InActivExpensesItem(expensesItemModel: expensesItemModel);
  }
}

class InActivExpensesItem extends StatelessWidget {
  const InActivExpensesItem({super.key, required this.expensesItemModel});

  final AllExpensesItemModel expensesItemModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),

        border: Border.all(color: Color(0xffF1F1F1)),
      ),
      padding: EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AllExpensesItemHeader(expensesItemModel: expensesItemModel),
          AllExpensesItem(expensesItemModel: expensesItemModel),
        ],
      ),
    );
  }
}

class ActivExpensesItem extends StatelessWidget {
  const ActivExpensesItem({super.key, required this.expensesItemModel});

  final AllExpensesItemModel expensesItemModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xff4EB7F2),
        border: Border.all(color: Color(0xff4EB7F2)),
      ),
      padding: EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AllExpensesItemHeader(
            expensesItemModel: expensesItemModel,
            color: Colors.white,
            imageColor: Colors.white,
            backgroundImageColor: Color(0xff60BEF3),
          ),
          AllExpensesItem(
            expensesItemModel: expensesItemModel,
            titleColor: Colors.white,
            priceColor: Colors.white,
            dateColor: Color(0xffFAFAFA),
          ),
        ],
      ),
    );
  }
}
