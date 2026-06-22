import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/custom_drawer.dart';

class DeskTopView extends StatelessWidget {
  const DeskTopView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const Expanded(child: CustomDrawer()),
          const Expanded(flex: 2, child: Center(child: Text('Dashboard'))),
          
        ],
      ),
    );
  }
}
