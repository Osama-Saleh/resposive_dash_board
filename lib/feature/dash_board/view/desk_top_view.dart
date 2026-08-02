import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/all_expenses_items_list_view.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/custom_drawer.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/quick_invoice_view.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/section_card.dart';

class DeskTopView extends StatelessWidget {
  const DeskTopView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(child: CustomDrawer()),
          SizedBox(width: 14),
          Expanded(
            flex: 2,
            child: Column(
              children: [
                AllExpensesItemsListView(),
                SizedBox(height: 14),
                QuickInvoiceView(),
              ],
            ),
          ),
          SizedBox(width: 14),
          Expanded(child: SectionCard()),
        ],
      ),
    );
  }
}
