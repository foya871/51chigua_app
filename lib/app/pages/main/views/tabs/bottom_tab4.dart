/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:36:29
 * @LastEditTime: 2024-10-28 19:51:03
 * @LastEditors: ziqi jhzq12345678
 * @Description:
 * @FilePath: /chigua_app/lib/src/views/main/views/tabs/community_tab.dart
 */
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:chigua_app/app/pages/community/controllers/community_main_page_controller.dart';
import 'package:chigua_app/app/pages/community/views/community_recommend_page.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BottomTab4 extends StatelessWidget {
  BottomTab4({super.key});

  final controller = Get.put(CommunityMainPageController());

  Widget _buildTabBar() {
    final tabs = controller.tabs
        .map((e) => Tab(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(e.name ?? ''),
              ),
            ))
        .toList();
    final indicatorColor = Styles.color.primary;
    final fontSize = Styles.fontSize.m;
    const selectedColor = COLOR.color_333333;
    const unselectedColor = COLOR.color_666666;
    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: fontSize,
    );
    return Container(
      alignment: Alignment.centerLeft,
      child: TabBar(
        tabAlignment: TabAlignment.start,
        tabs: tabs,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        isScrollable: true,
        dividerHeight: 0,
        indicator: EasyFixedIndicator(
          color: indicatorColor,
          width: 28.w,
          height: 3.w,
        ),
        indicatorPadding: EdgeInsets.only(bottom: 6.w),
        labelPadding: EdgeInsets.only(right: 20.w),
        overlayColor: MaterialStateProperty.all(Colors.transparent),
      ),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      children: controller.tabs.map((v) {
        return initTemplate(
          v.id ?? '',
        );
      }).toList(),
    );
  }

  //0001-推荐，10002-喜欢
  Widget initTemplate(String classId) {
    return CommunityRecommendPage(
      classId: classId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTabController(
        length: controller.tabs.length,
        initialIndex: 1,
        child: Column(
          children: <Widget>[
            Obx(() {
              return _buildTabBar().marginOnly(left: 16.w, right: 16.w);
            }),
            Obx(() {
              return Expanded(child: _buildTabBarView());
            }),
          ],
        ),
      ),
    );
  }
}
