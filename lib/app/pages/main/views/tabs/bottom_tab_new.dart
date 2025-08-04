import 'package:chigua_app/app/launch_page.dart';
import 'package:chigua_app/app/pages/live/live_page.dart';
import 'package:chigua_app/app/pages/live/live_page_controller.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'bottom_tab1.dart';
import 'bottom_tab4.dart';

class BottomTabNew extends StatefulWidget {
  const BottomTabNew({super.key});

  @override
  State<BottomTabNew> createState() => _BottomTabNewState();
}

class _BottomTabNewState extends State<BottomTabNew> {
  List<Tab> tabs = const [
    Tab(text: "吃瓜"),
    Tab(text: "社区"),
    Tab(text: "直播"),
  ];

  @override
  void initState() {
    super.initState();
    Get.lazyPut(() => LivePageController());
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: tabs.length,
        child: Scaffold(
          appBar: AppBar(
            title: TabBar(
              tabs: tabs,
              isScrollable: true,
              tabAlignment: TabAlignment.center,
              dividerHeight: 0,
              labelColor: COLOR.color_333333,
              unselectedLabelColor: COLOR.color_666666,
              labelStyle:
                  TextStyle(fontSize: 16.w, fontWeight: FontWeight.w600),
              unselectedLabelStyle: TextStyle(fontSize: 16.w),
              indicatorColor: COLOR.themeSelectedColor,
            ),
          ),
          body: TabBarView(
            children: [
              const BottomTab1(),
              BottomTab4(),
              const LivePage(),
            ],
          ),
        ));
  }
}
