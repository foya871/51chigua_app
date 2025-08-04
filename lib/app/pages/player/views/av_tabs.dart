/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 09:46:01
 * @LastEditTime: 2024-11-08 09:43:12
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/views/av_tabs.dart
 */
import 'package:chigua_app/app/pages/player/views/av_recommend_list.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../common/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'av_comments_box.dart';
import 'av_common_info.dart';

class AvTabs extends StatelessWidget {
  final VideoPlayController vc;
  const AvTabs({super.key, required this.vc});

  _buildTabBoxs(List<String> titles) {
    return Expanded(
      child: TabBarView(
        children: titles.map((e) {
          final index = titles.indexOf(e);
          if (index == 0) return AvCommonInfo(vc: vc);
          if (index == 1) {
            return AvRecommendList(vc: vc);
          }
          return AvCommentsBox(vc: vc);
        }).toList(),
      ),
    );
  }

  _buildTabHeaders(List<String> titles) {
    final tabsss = titles.map((e) => Tab(text: e)).toList();
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TabBar(
          tabs: tabsss,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorSize: TabBarIndicatorSize.label,
          indicator: EasyFixedIndicator(
              borderRadius: Styles.borderRadius.m,
              color: COLOR.hexColor("#f75159"),
              width: 10.w,
              height: 3.w),
          labelStyle: TextStyle(
              color: COLOR.hexColor("#f75159"),
              fontSize: 16.w,
              fontWeight: FontWeight.bold),
          unselectedLabelStyle:
              TextStyle(color: COLOR.hexColor("#666"), fontSize: 16.w),
          indicatorPadding: EdgeInsets.only(bottom: 8.w),
          dividerColor: Colors.white,
        ).paddingLeft(14.w),
        const Expanded(child: SizedBox()),
        // EasyButton.child(Row(
        //   crossAxisAlignment: CrossAxisAlignment.center,
        //   children: [
        //     Text("切换线路",
        //         style: kTextStyle(COLOR.hexColor("#999"), fontsize: 12.w)),
        //     SizedBox(width: 6.w),
        //     Image.asset(AppImagePath.player_choose_line,
        //         width: 11.w, height: 11.w)
        //   ],
        // )).marginRight(12.w).onOpaqueTap(() {})
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final permissioH =
        vc.video.value.canWatch == true ? 0 : VideoPlayController.permissionH;
    final remainH = Get.height -
        VideoPlayController.videoH -
        permissioH -
        Get.statusBarHeight;
    final titles = ["简介", '推荐', "评论"];
    return SizedBox(
      width: double.infinity,
      height: remainH,
      child: DefaultTabController(
        length: titles.length,
        child: Column(
          children: [
            _buildTabHeaders(titles),
            _buildTabBoxs(titles),
          ],
        ),
      ),
    );
  }
}
