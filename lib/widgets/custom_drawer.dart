import 'package:flutter/material.dart';
import 'package:resp_adapt_dashboard/models/drawer_item_model.dart';
import 'package:resp_adapt_dashboard/models/user_info_list_tile_model.dart';
import 'package:resp_adapt_dashboard/utils/app_images.dart';
import 'package:resp_adapt_dashboard/widgets/active_and_in_active_drawer_item.dart';
import 'package:resp_adapt_dashboard/widgets/drawer_items_list_view.dart';
import 'package:resp_adapt_dashboard/widgets/user_info_list_tile.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: const CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: UserInfoCard(
              uilModel: UserInfoCardModel(
                title: 'Lekan Okeowo',
                subTitle: 'demo@gmail.com',
                image: Assets.imagesAvatar3,
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 8)),
          DrawerItemsListView(),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                Expanded(child: SizedBox()),
                InActiveDrawerItem(
                  drawerItemModel: DrawerItemModel(
                    image: Assets.imagesSettings,
                    title: 'Setings System',
                  ),
                ),
                InActiveDrawerItem(
                  drawerItemModel: DrawerItemModel(
                    image: Assets.imagesLogout,
                    title: 'Log Out',
                  ),
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
