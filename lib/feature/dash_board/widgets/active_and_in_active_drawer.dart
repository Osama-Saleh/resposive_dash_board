import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_dash_board/core/utils/app_text_style.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/drawer_item_model.dart';

class ActiveAndInActiveDrawer extends StatelessWidget {
  final DrawerItemModel drawerItemModel;
  final bool isActive;
  const ActiveAndInActiveDrawer({
    super.key,
    required this.drawerItemModel,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return isActive
        ? ActiveDrawer(drawerItemModel: drawerItemModel)
        : InActiveDrawer(drawerItemModel: drawerItemModel);
  }
}

class InActiveDrawer extends StatelessWidget {
  const InActiveDrawer({super.key, required this.drawerItemModel});

  final DrawerItemModel drawerItemModel;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(drawerItemModel.image),
      title: FittedBox(
        alignment: AlignmentDirectional.centerStart,
        fit: BoxFit.scaleDown,
        child: Text(
          drawerItemModel.title,
          style: AppTextStyles.styleMedium16(context),
        ),
      ),
    );
  }
}

class ActiveDrawer extends StatelessWidget {
  const ActiveDrawer({super.key, required this.drawerItemModel});

  final DrawerItemModel drawerItemModel;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(drawerItemModel.image),
      title: FittedBox(
        alignment: AlignmentDirectional.centerStart,
        fit: BoxFit.scaleDown,
        child: Text(
          drawerItemModel.title,
          style: AppTextStyles.styleBold16(context),
        ),
      ),
      trailing: Container(width: 3.27, color: Color(0xff4EB7F2)),
    );
  }
}
