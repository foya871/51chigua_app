import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/app/pages/community/controllers/topic_detail_page_controller.dart';
import 'package:chigua_app/app/pages/community/views/community_list_page.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:get/get.dart';

class TopicDetailPage extends StatelessWidget {
  final controller = Get.put(TopicDetailPageController());

  TopicDetailPage({super.key});

  final List<String> _tabs = ['最新', '热门', '图文', '视频'];

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      iconTheme: const IconThemeData(color: COLOR.color_666666),
      title: Obx(() {
        return Text(controller.topic.value,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 18.w,
              fontWeight: FontWeight.w500,
            ));
      }),
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(32.h),
        child: _buildTopView(),
      ),
    );
  }

  Widget _buildTopView() {
    return Obx(() {
      return Container(
        color: COLOR.color_fdeeef,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: <Widget>[
                Text(
                  '#${Utils.numFmtCh(controller.communityTopic.value.fakeWatchTimes ?? 0)}人浏览过',
                  style: TextStyle(
                    fontSize: 11.w,
                    color: COLOR.color_666666,
                  ),
                ),
                Text(
                  '#${Utils.numFmtCh(controller.communityTopic.value.fakeLikeNum ?? 0)}人进行收藏',
                  style: TextStyle(
                    fontSize: 11.w,
                    color: COLOR.color_666666,
                  ),
                ).marginOnly(left: 22.w),
              ],
            ),
            Row(
              children: <Widget>[
                Image.asset(
                  controller.communityTopic.value.isFavorites == true
                      ? AppImagePath.home_sc_y
                      : AppImagePath.home_sc,
                  width: 15.w,
                  height: 14.w,
                ),
                SizedBox(width: 5.w),
                Text(
                  controller.communityTopic.value.isFavorites == true
                      ? '已收藏'
                      : '收藏',
                  style: TextStyle(
                    color: controller.communityTopic.value.isFavorites == true
                        ? COLOR.color_ff0331
                        : COLOR.color_333333,
                    fontSize: 11.w,
                  ),
                )
              ],
            ).onOpaqueTap(() async {
              await controller.topicSubscribe();
            }),
          ],
        ).paddingOnly(left: 16.w, top: 8.h, right: 16.w, bottom: 8.h),
      );
    });
  }

  Widget _buildTabBar() {
    final tabs = _tabs.map((e) => Text(e)).toList();
    final fontSize = Styles.fontSize.sm;
    const selectedColor = COLOR.color_ff0331;
    const unselectedColor = COLOR.color_333333;
    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: fontSize,
    );
    return SizedBox(
      height: 20.w,
      child: TabBar(
        tabs: tabs,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        dividerHeight: 0,
        dividerColor: Colors.transparent,
        indicator: const BoxDecoration(),
        labelPadding: EdgeInsets.only(right: 40.w),
        overlayColor: MaterialStateProperty.all(Colors.transparent),
      ),
    ).marginOnly(left: 16.w, top: 22.w);
  }

  Widget _buildTabBarView() {
    return TabBarView(
      children: _tabs.asMap().entries.map((tab) {
        return initTemplate(tab.key);
      }).toList(),
    ).marginOnly(left: 16.w, top: 22.w, right: 16.w);
  }

  Widget initTemplate(int index) {
    if (index == 0) {
      return CommunityListPage(
        dataType: 5,
        topicId: controller.topicId.value,
      );
    }
    if (index == 1) {
      return CommunityListPage(
        dataType: 6,
        topicId: controller.topicId.value,
      );
    }
    if (index == 2) {
      return CommunityListPage(
        dataType: 7,
        topicId: controller.topicId.value,
      );
    }
    return CommunityListPage(
      dataType: 8,
      topicId: controller.topicId.value,
    );
  }

  Widget _buildBodyView() {
    return DefaultTabController(
      length: _tabs.length,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTabBar(),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
    );
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildBodyView(),
    );
  }
}
