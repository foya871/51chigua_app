import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/subscription_renewal/subscription_renewal_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:chigua_app/app/model/community/community_model.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/app/pages/community/views/community_bottom_cell.dart';
import 'package:chigua_app/app/pages/community/views/community_picture_cell.dart';
import 'package:chigua_app/app/pages/community/views/community_top_cell.dart';

class CommunityCell extends StatelessWidget {
  final CommunityModel data;
  final bool? hideTopView;

  const CommunityCell({
    super.key,
    required this.data,
    this.hideTopView,
  });

  Future vipDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 310.w,
            height: 228.w,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.community_dialog_bg),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '此内容需会员用户才可查看',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 69.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Image.asset(
                        AppImagePath.community_dialog_cancel,
                        width: double.infinity,
                        height: 41.w,
                        fit: BoxFit.cover,
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                      }),
                    ),
                    SizedBox(
                      width: 18.w,
                    ),
                    Expanded(
                      child: Image.asset(
                        AppImagePath.community_dialog_vip,
                        width: double.infinity,
                        height: 41.w,
                        fit: BoxFit.cover,
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                        Get.toMembershipCenter(tabIndex: 0);
                      }),
                    ),
                  ],
                ).marginOnly(left: 26.w, top: 50.w, right: 26.w),
              ],
            ),
          ),
        );
      },
    );
  }

  Future subscribeDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 310.w,
            height: 228.w,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.community_dialog_bg),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '应博主要求',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 56.w),
                Text(
                  '此内容需订阅后才可进行查看',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 0.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Image.asset(
                        AppImagePath.community_dialog_cancel,
                        width: double.infinity,
                        height: 41.w,
                        fit: BoxFit.cover,
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                      }),
                    ),
                    SizedBox(
                      width: 18.w,
                    ),
                    Expanded(
                      child: Image.asset(
                        AppImagePath.community_dialog_subscribe,
                        width: double.infinity,
                        height: 41.w,
                        fit: BoxFit.cover,
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                        Get.bottomSheet(
                          isScrollControlled: true,
                          SubscriptionRenewalView(
                            userId: data.userId ?? 0,
                            height: 450.w,
                          ),
                        );
                      }),
                    ),
                  ],
                ).marginOnly(left: 26.w, top: 40.w, right: 26.w),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: COLOR.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Visibility(
            maintainSize: false,
            maintainAnimation: true,
            maintainState: true,
            maintainInteractivity: false,
            visible: hideTopView != true,
            child: CommunityTopCell(
              data: data,
            ),
          ),
          Text(
            data.title ?? '',
            style: TextStyle(
              fontSize: 15.w,
              color: COLOR.color_333333,
            ),
          ).marginOnly(top: 7.w),
          CommunityPictureCell(
            data: data,
            width: 105,
            height: 105,
          ).marginOnly(top: 7.w),
          CommunityBottomCell(
            data: data,
          ),
        ],
      )
          .marginOnly(left: 14.w, top: 14.w, right: 14.w, bottom: 14.w)
          .onOpaqueTap(() {
        Get.toCommunityDetail(dynamicId: data.dynamicId ?? 0);
      }),
    ).marginOnly(bottom: 8.w);
  }
}
