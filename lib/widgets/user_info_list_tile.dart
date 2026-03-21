import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:resp_adapt_dashboard/models/user_info_list_tile_model.dart';
import 'package:resp_adapt_dashboard/utils/app_styles.dart';

class UserInfoCard extends StatelessWidget {
  const UserInfoCard({super.key, required this.uilModel});
  final UserInfoCardModel uilModel;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: const Color(0xFFFAFAFA),
      child: ListTile(
        leading: SvgPicture.asset(uilModel.image),
        title: Text(uilModel.title, style: AppStyles.styleSemiBold16),
        subtitle: Text(uilModel.subTitle, style: AppStyles.styleRegular12),
      ),
    );
  }
}
