import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_images.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/all_expenses_item_model.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/all_expenses.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/header_all_expenses.dart';

class AllExpensesItemsListView extends StatefulWidget {
  const AllExpensesItemsListView({super.key});

  @override
  State<AllExpensesItemsListView> createState() =>
      _AllExpensesItemsListViewState();
}

class _AllExpensesItemsListViewState extends State<AllExpensesItemsListView> {
  List<AllExpensesItemModel> allExpensesItemModel = [
    AllExpensesItemModel(
      image: AppImage.imagesBalance,
      title: 'Balance',
      date: 'April 2022',
      price: r'$20,129',
    ),
    AllExpensesItemModel(
      image: AppImage.imagesIncome,
      title: 'Income',
      date: 'April 2022',
      price: r'$20,129',
    ),
    AllExpensesItemModel(
      image: AppImage.imagesExpenses,
      title: 'Expenses',
      date: 'April 2022',
      price: r'$20,129',
    ),
  ];
  int selectedIndex = 0;
  //
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Column(
        children: [
          HeaderAllExpenses(),
          SizedBox(height: 14),
          IntrinsicHeight(
            child: Row(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: allExpensesItemModel.asMap().entries.map((e) {
                int index = e.key;
                var item = e.value;
                return Expanded(
                  child: InkWell(
                    onTap: () {
                      if (selectedIndex != index) {
                        setState(() {
                          selectedIndex = index;
                        });
                      }
                    },
                    child: AllExpenses(
                      expensesItemModel: item,
                      isActive: selectedIndex == index,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
