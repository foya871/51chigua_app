import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../community/views/community_ad_cell.dart';
import 'live_page_controller.dart';
import 'tab_child_view.dart';

class LivePage extends GetView<LivePageController> {
  const LivePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildTabBar(),
      body: _buildTabView(),
    );
  }

  _buildTabBar() {
    return TabBar(
      tabs: controller.tabs,
      controller: controller.tabController,
      dividerHeight: 0,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      labelColor: COLOR.themeSelectedColor,
      unselectedLabelColor: COLOR.color_676C73,
      labelStyle: TextStyle(fontSize: 16.w, fontWeight: FontWeight.w600),
      unselectedLabelStyle: TextStyle(fontSize: 16.w),
      indicator: const BoxDecoration(),
    );
  }

  _buildTabView() {
    return TabBarView(
      controller: controller.tabController,
      children: List.generate(
        controller.tabs.length,
        (index) => TabChildView(tabIndex: index).keepAlive,
      ),
    );
  }
}
