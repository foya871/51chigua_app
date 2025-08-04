import 'package:chigua_app/common/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:chigua_app/app/pages/mine/membership_center/membership_center_page_controller.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_view/tab_card_pack_page.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_view/tab_membership_page.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_view/tab_wallet_page.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_view/tab_zero_cost_purchase_page.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MembershipCenterPage extends GetView<MembershipCenterPageController> {
  const MembershipCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: AppBar(
        backgroundColor: COLOR.color_F8F8F8,
        title: TabBar(
          controller: controller.tabController,
          tabAlignment: TabAlignment.center,
          tabs: controller.tabs,
          labelStyle: TextStyle(
            color: COLOR.color_333333,
            fontSize: 16.w,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: TextStyle(
            color: COLOR.color_333333,
            fontSize: 16.w,
          ),
          isScrollable: true,
          dividerHeight: 0,
          indicator: EasyFixedIndicator(
            color: COLOR.themeSelectedColor,
            width: 18.w,
            height: 3.w,
          ),
          indicatorWeight: 5,
          labelPadding: EdgeInsets.symmetric(horizontal: 20.w),
        ),
      ),
      body: TabBarView(
        controller: controller.tabController,
        children: const [
          TabMembershipPage(),
          TabWalletPage(),
          TabZeroCostPurchasePage(),
          TabCardPackPage(),
        ],
      ),
    );
  }
}
