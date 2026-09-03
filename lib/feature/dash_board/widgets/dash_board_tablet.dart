import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/all_expenses_screen.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/custom_drawer.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/section_card.dart';

class DashBoardTablet extends StatelessWidget {
  const DashBoardTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(child: CustomDrawer()),
          SizedBox(width: 32),
          Expanded(
            flex: 3,
            child: SingleChildScrollView(
              child: Column(children: [AllExpensesScreen(), SectionCard()]),
            ),
          ),
          SizedBox(width: 32),
        ], 
      ),
    );
  }
}
