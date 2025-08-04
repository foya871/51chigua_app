import 'package:chigua_app/app/pages/mine/message_center/tab_view/tab_subscriptions_page.dart';
import 'package:chigua_app/common/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:chigua_app/app/pages/mine/message_center/tab_view/tab_all_page.dart';
import 'package:chigua_app/app/pages/mine/message_center/tab_view/tab_comment_page.dart';
import 'package:chigua_app/app/pages/mine/message_center/tab_view/tab_fans_page.dart';
import 'package:chigua_app/app/pages/mine/message_center/tab_view/tab_official_page.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'message_center_page_controller.dart';

class MessageCenterPage extends GetView<MessageCenterPageController> {
  const MessageCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: AppBar(
        backgroundColor: COLOR.white,
        title: const TextView("消息"),
        bottom: TabBar(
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
          indicatorWeight: 1,
          labelPadding: EdgeInsets.symmetric(horizontal: 20.w),
        ),
      ),
      body: TabBarView(
        controller: controller.tabController,
        children: const [
          TabAllPage(),
          TabOfficialPage(),
          TabSubscriptionsPage(), //暂时不要了
          TabCommentPage(),
          TabFansPage(),
        ],
      ),
    );
  }
}
