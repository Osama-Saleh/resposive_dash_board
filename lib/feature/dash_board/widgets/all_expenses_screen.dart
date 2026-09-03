import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/all_expenses_items_list_view.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/quick_invoice_view.dart';

class AllExpensesScreen extends StatelessWidget {
  const AllExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AllExpensesItemsListView(),
        SizedBox(height: 14),
        QuickInvoiceView(),
      ],
    );
  }
}
