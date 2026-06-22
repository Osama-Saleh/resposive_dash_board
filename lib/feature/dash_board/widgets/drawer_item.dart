import 'package:flutter/material.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/drawer_item_model.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/active_and_in_active_drawer.dart';

class DrawerItem extends StatefulWidget {
  const DrawerItem({super.key, required this.drawerItemList});

  final List<DrawerItemModel> drawerItemList;
  @override
  State<DrawerItem> createState() => _DrawerItemState();
}

class _DrawerItemState extends State<DrawerItem> {
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            if (activeIndex != index) {
              activeIndex = index;
              setState(() {});
            }
          },
          child: ActiveAndInActiveDrawer(
            drawerItemModel: widget.drawerItemList[index],
            isActive: activeIndex == index,
          ),
        );
      },
      itemCount: widget.drawerItemList.length,
    );
  }
}
