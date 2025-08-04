import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:collection/collection.dart';
import 'package:date_format/date_format.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../common/assets/styles.dart';
import '../../../../common/components/news/news_cell.dart';
import '../../../../common/components/news/news_rank_cell.dart';
import '../../../../common/components/no_more/no_data_sliver_list.dart';
import '../../../../common/utils/extension.dart';
import '../../../routes/routes.dart';
import '../common/base/shi_pin_date_picker.dart';
import '../common/base/shi_pin_gossip_search_input.dart';
import '../controllers/gossip_rank_history_page_controller.dart';

class GossipRankHistoryPage extends GetView<GossipRankHistoryPageController> {
  const GossipRankHistoryPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      title: TabBar(
        tabs: GossipRankHistoryPageController.tabs
            .map((e) => Tab(text: e))
            .toList(),
        tabAlignment: TabAlignment.center,
        indicatorColor: Styles.color.transparent,
        dividerColor: Styles.color.transparent,
        labelStyle: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: Styles.fontSize.sm,
        ),
        labelColor: Styles.color.primaryText,
        unselectedLabelColor: const Color(0xff666665),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: Styles.fontSize.sm,
        ),
      ),
      actions: [
        Image.asset(
          AppImagePath.icons_search,
          width: 20.w,
          height: 20.w,
        ).baseMarginR.onTap(() => Get.toNamed(Routes.search)),
      ],
    );
  }

  Widget _buildRankTypeTabBar() {
    return SizedBox(
      // color: Colors.amber,
      width: double.infinity,
      child: ButtonsTabBar(
        tabs: GossipRankHistoryPageController.rankTypeTabs
            .map((e) => Tab(text: e.item1))
            .toList(),
        backgroundColor: const Color(0xffffe6e6),
        unselectedBackgroundColor: const Color(0xfff2f2f2),
        radius: 4.w,
        height: 35.w,
        width: 95.w,
        labelStyle: TextStyle(
          color: const Color(0xfff6535b),
          fontSize: Styles.fontSize.sm,
          fontWeight: FontWeight.bold,
        ),
        contentCenter: true,
        buttonMargin: EdgeInsets.symmetric(horizontal: 8.w),
        contentPadding: EdgeInsets.zero,
        unselectedLabelStyle: TextStyle(
          color: const Color(0xff1f1f1f),
          fontSize: Styles.fontSize.sm,
          fontWeight: FontWeight.bold,
        ),
        // splashColor: Styles.color.transparent,
      ),
    );
  }

  Widget _buildRankTypeTabBarView() {
    return TabBarView(
      children: GossipRankHistoryPageController.rankTypeTabs.mapIndexed((i, e) {
        return EasyRefresh(
          refreshOnStart: true,
          onRefresh: () => controller.onRefreshRankType(i),
          child: CustomScrollView(
            slivers: [
              Obx(() {
                final data = controller.rankData.getData(i);
                final dataInited = controller.rankData.dataInited(i);
                return NoDataSliverList.separated(
                  itemCount: data.length,
                  itemBuilder: (ctx, i) =>
                      NewsRankCell(idx: data[i].index, data: data[i].model),
                  separatorBuilder: (context, index) => SizedBox(height: 8.w),
                  noData: dataInited,
                );
              })
            ],
          ),
        ).keepAlive;
      }).toList(),
    );
  }

  Widget _buildRankTabBarView() {
    return DefaultTabController(
      length: GossipRankHistoryPageController.rankTypeTabs.length,
      initialIndex: 1,
      child: Column(
        children: [
          SizedBox(height: 10.w),
          _buildRankTypeTabBar().marginHorizontal(8.w),
          SizedBox(height: 19.w),
          Expanded(child: _buildRankTypeTabBarView().baseMarginHorizontal),
        ],
      ),
    );
  }

  Widget _buildHistoryInputRow() {
    return Row(
      children: [
        SizedBox(
          width: 232.w,
          height: 36.w,
          child: ShiPinGossipSearchInput(onSearch: controller.onInputFinish),
        ),
        ShiPinDatePicker(
          initDate: controller.historyDate.value,
          onSelect: controller.onSelectHistoryDate,
        ),
      ],
    );
  }

  Widget _buildHistoryDate() {
    return Obx(
      () => Text(
        formatDate(
            controller.historyDate.value, ['yyyy', '-', 'mm', '-', 'dd']),
        style: TextStyle(
          fontSize: Styles.fontSize.lm,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSliverHistoryGossip() {
    return Obx(() {
      final data = controller.historyData.data;
      final dataInited = controller.historyData.dataInited;
      return NoDataSliverList.separated(
        itemCount: data.length,
        itemBuilder: (ctx, i) => NewsCell(
          data: data[i],
          name: data[i].classify?.firstOrNull ?? '',
        ),
        separatorBuilder: (ctx, i) => SizedBox(height: 8.w),
        noData: dataInited,
      );
    });
  }

  Widget _buildHistoryTabBarView(BuildContext context) {
    return EasyRefresh.builder(
      controller: controller.historyERController,
      onRefresh: controller.onRefreshHistory,
      onLoad: controller.onLoadHisotry,
      refreshOnStart: true,
      childBuilder: (context, physics) {
        return CustomScrollView(
          physics: physics,
          slivers: [
            _buildHistoryInputRow().sliver,
            SizedBox(height: 21.w).sliver,
            _buildHistoryDate().sliver,
            SizedBox(height: 12.w).sliver,
            _buildSliverHistoryGossip(),
          ],
        ).baseMarginLtr;
      },
    );
  }

  Widget _buildTabBarView(BuildContext context) {
    return TabBarView(children: [
      _buildRankTabBarView(),
      _buildHistoryTabBarView(context),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: GossipRankHistoryPageController.tabs.length,
      child: Scaffold(
        appBar: _buildAppBar(),
        body: _buildTabBarView(context),
      ),
    );
  }
}
