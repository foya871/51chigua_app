/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 21:37:41
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-28 19:52:16
 * @FilePath: /chigua_app/lib/src/views/main/views/tabs/home_tab.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

// import 'package:chigua_app/app/modules/discover/view.dart';
import 'package:chigua_app/app/modules/discover/acg/view.dart';
import 'package:chigua_app/app/modules/discover/gossip/view.dart';
import 'package:chigua_app/app/modules/discover/topic/view.dart';
import 'package:chigua_app/app/modules/discover/video/view.dart';
import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BottomTab3 extends StatefulWidget {
  const BottomTab3({super.key, this.tabIndex = 0});

  final int tabIndex;

  @override
  State<BottomTab3> createState() => _BottomTab3State();
}

class _BottomTab3State extends State<BottomTab3> {
  static const _contents = ["视频", "吃瓜", "话题", "ACG"];

  int _tabIndex = 0;

  @override
  void initState() {
    _tabIndex = widget.tabIndex > _contents.length ? 0 : widget.tabIndex;
    super.initState();
  }

  Widget _buildAppBarTitleIsATabBar() {
    return TabBar(
      tabs: _contents.map((e) => Text(e)).toList(),
      tabAlignment: TabAlignment.center,
      indicatorColor: Colors.transparent,
      dividerColor: Colors.transparent,
      labelPadding: EdgeInsets.symmetric(horizontal: 10.w),
      labelStyle: TextStyle(
        fontSize: 15.w,
        color: const Color(0xffff0331),
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: TextStyle(
        fontSize: 15.w,
        color: const Color(0xff333333),
        fontWeight: FontWeight.w400,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _contents.length,
      initialIndex: _tabIndex,
      child: Scaffold(
        appBar: AppBar(
          title: _buildAppBarTitleIsATabBar(),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 16.6.w),
              child: GestureDetector(
                onTap: () {
                  Get.toMembershipCenterVip();
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 22.8.w,
                      width: 19.2.w,
                      child: Image.asset("assets/icon/discover_vip.png"),
                    ),
                    Text(
                      "VIP",
                      style: TextStyle(
                        fontSize: 11.w,
                        color: const Color(0xff333333),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
        body: const TabBarView(
          children: [
            KeepAliveWrapper(child: DiscoverVideoView()),
            KeepAliveWrapper(child: DiscoverGossipView()),
            KeepAliveWrapper(child: DiscoverTopicView()),
            KeepAliveWrapper(child: DiscoverACGView()),
          ],
        ),
      ),
    );
  }
}
