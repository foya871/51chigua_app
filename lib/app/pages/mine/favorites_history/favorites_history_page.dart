import 'package:chigua_app/app/pages/mine/favorites_history/tab_view/tab_chigua_page.dart';
import 'package:chigua_app/app/pages/mine/favorites_history/tab_view/tab_comics_page.dart';
import 'package:chigua_app/app/pages/mine/favorites_history/tab_view/tab_dynamic_page.dart';
import 'package:chigua_app/app/pages/mine/favorites_history/tab_view/tab_video_page.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'favorites_history_page_controller.dart';

class FavoritesHistoryPage extends GetView<FavoritesHistoryPageController> {
  const FavoritesHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: AppBar(
        backgroundColor: COLOR.white,
        title: TextView(controller.title.value),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(35.w),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TabBar(
              controller: controller.tabController,
              tabAlignment: TabAlignment.center,
              tabs: controller.tabs,
              labelStyle: TextStyle(
                color: COLOR.themeSelectedColor,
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
        ),
      ),
      body: TabBarView(
        controller: controller.tabController,
        children: [
          TabVideoPage(title: controller.title.value),
          TabChiguaPage(title: controller.title.value),
          TabDynamicPage(title: controller.title.value),
          TabComicsPage(title: controller.title.value),
        ],
      ),
    );
  }
}
