import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/all_expenses_screen.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/custom_drawer.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/section_card.dart';

class MobileLayOutView extends StatefulWidget {
  const MobileLayOutView({super.key});

  @override
  State<MobileLayOutView> createState() => _MobileLayOutViewState();
}

class _MobileLayOutViewState extends State<MobileLayOutView> {
  final GlobalKey<ScaffoldState> scafoldKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scafoldKey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            scafoldKey.currentState!.openDrawer();
          },
          icon: Icon(Icons.menu),
        ),
      ),

      drawer: CustomDrawer(),
      body: SingleChildScrollView(
        child: Column(children: [AllExpensesScreen(), SectionCard()]),
      ),
    );
  }
}
