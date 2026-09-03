import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/all_expenses_screen.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/custom_drawer.dart';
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
            flex: 3,
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Row(
                    children: [
                      Expanded(flex: 2, child: AllExpensesScreen()),
                      SizedBox(width: 14),
                      Expanded(child: SectionCard()),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
