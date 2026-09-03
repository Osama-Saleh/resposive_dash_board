import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_images.dart';
import 'package:responsive_dash_board/feature/dash_board/data_source/model/drawer_item_model.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/active_and_in_active_drawer.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/drawer_item.dart';
import 'package:responsive_dash_board/feature/dash_board/widgets/user_info_list_tile.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});
  static List<DrawerItemModel> drawerItemList = [
    DrawerItemModel(title: 'Dashboard', image: AppImage.imagesDashboard),
    DrawerItemModel(
      title: 'My Transaction',
      image: AppImage.imagesMyTransaction,
    ),
    DrawerItemModel(title: 'Statistics', image: AppImage.imagesStatistics),
    DrawerItemModel(title: 'Wallet Account', image: AppImage.imagesWallet),
    DrawerItemModel(
      title: 'My Investments',
      image: AppImage.imagesMyInvestment,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * .5,
      color: Colors.white,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: UserInfoListTile(
              image: AppImage.imagesAvatar3,
              title: 'Lekan Okeowo',
              subtitle: 'demo@gmail.com',
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 8)),

          DrawerItem(drawerItemList: drawerItemList),
          // Spacer(),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                Expanded(child: SizedBox()),
                InActiveDrawer(
                  drawerItemModel: DrawerItemModel(
                    title: 'Setting system',
                    image: AppImage.imagesSettingSystem,
                  ),
                ),
                InActiveDrawer(
                  drawerItemModel: DrawerItemModel(
                    title: 'Logout account',
                    image: AppImage.imagesLogout,
                  ),
                ),
                SizedBox(height: 48),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
