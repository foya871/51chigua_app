import 'package:chigua_app/app/model/adult_game_model/adult_game_model.dart';
import 'package:chigua_app/app/model/video_base_model.dart';
import 'package:chigua_app/app/pages/main/views/tabs/bottom_tab2.dart';
import 'package:chigua_app/app/pages/mine/purchases/item_game_view.dart';
import 'package:chigua_app/app/pages/mine/purchases/purchases_page_controller.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:chigua_app/common/components/video_item_view.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PurchasesPage extends GetView<PurchasesPageController> {
  const PurchasesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: AppBar(
        backgroundColor: COLOR.white,
        title: const TextView("我的购买"),
        bottom: PreferredSize(
            preferredSize: Size.fromHeight(35.w),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TabBar(
                controller: controller.tabController,
                tabAlignment: TabAlignment.start,
                tabs: controller.tabs,
                labelStyle: TextStyle(
                  color: COLOR.color_FF0331,
                  fontSize: 14.w,
                  fontWeight: FontWeight.bold,
                ),
                unselectedLabelStyle: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                ),
                isScrollable: true,
                dividerHeight: 0,
                indicator: const BoxDecoration(),
                indicatorWeight: 1,
                labelPadding: EdgeInsets.symmetric(horizontal: 20.w),
              ),
            )),
      ),
      body: TabBarView(
        controller: controller.tabController,
        children: controller.tabs.map((tab) {
          return KeepAliveWrapper(
            child: BaseRefreshWidget(
              controller,
              child: _buildTabContent(tab.text ?? ""),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTabContent(String tabName) {
    return tabName == "视频"
        ? PagedListView<int, VideoBaseModel>(
            padding: EdgeInsets.all(16.w),
            pagingController: controller.pagingVideoController,
            builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) =>
                  VideoItemView(model: item).onTap(() {
                Get.toPlayVideo(videoId: item.videoId!);
              }),
            ),
          )
        : PagedListView<int, AdultGameModel>(
            padding: EdgeInsets.all(16.w),
            pagingController: controller.pagingGameController,
            builderDelegate: PagedChildBuilderDelegate<AdultGameModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) =>
                  // AdultGameCell(model: item),
                  ItemGameView(
                imagePath: item.coverPicture ?? "",
                gameName: item.gameName ?? "",
                platformPC: item.hostType == 0 || item.hostType == 2,
                platformAndroid: item.hostType == 0 || item.hostType == 1,
                totalPlays: item.buyNum ?? 0,
                link: item.pcDownUrl ?? "",
                benefitCode: item.cheatNum ?? "",
              ),
            ),
          );
  }
}
