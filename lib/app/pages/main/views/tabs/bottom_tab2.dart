import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../common/assets/styles.dart';
import '../../../../../common/components/short_widget/search_entry_cell.dart';
import '../../../../../common/components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../../common/utils/extension.dart';
import '../../../../model/classify/classify_models.dart';
import '../../../../services/app_service.dart';
import '../../../../../common/utils/color.dart';
import '../../../shi_pin/common/shi_pin_tab/shi_pin_tab_factory.dart';
import '../../controllers/shi_pin_tab_controller.dart';

class BottomTab2 extends GetView<ShiPinTabController> {
  const BottomTab2({super.key});

  Widget _buildTabBar(List<ClassifyModel> shiPinTabs) {
    final tabs = shiPinTabs.map((e) => Tab(text: e.classifyTitle)).toList();
    final indicatorColor = Styles.color.primary;
    final fontSize = Styles.fontSize.sm;
    final unselectedColor = Styles.color.greyBlackText;
    final selectedStyle = TextStyle(
      color: COLOR.hexColor('#333'),
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: fontSize,
    );
    return SizedBox(
      width: 1.sw,
      child: Stack(
        children: [
          TabBar(
              controller: controller.tabController,
              tabAlignment: TabAlignment.start,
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
              labelColor: COLOR.hexColor('#333'),
              indicatorWeight: 1,
              padding: EdgeInsets.only(right: 40.w),
              labelPadding: EdgeInsets.only(right: 20.w),
              tabs: tabs),
          Positioned(
            right: 0,
            top: 3.w,
            child: Container(
              width: 43.w,
              height: 44.w,
              padding: EdgeInsets.only(right: 16.w, left: 5.w),
              color: COLOR.hexColor('#f8f8f8'),
              child: Image.asset(
                'assets/search/ic_draw.png',
                width: 22.w,
                height: 22.w,
              ),
            ).onOpaqueTap(() {
              controller.scaffoldKey.currentState?.openEndDrawer();
            }),
          )
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return const SearchEntryCell();
  }

  Widget _buildTabBarView(List<ClassifyModel> homeTabs) {
    final views = homeTabs
        .map((e) => ShiPinTabFactory.create(e.classifyId, e.type).keepAlive)
        .toList();
    return TabBarView(controller: controller.tabController, children: views);
  }

  Widget _buildDraw() {
    return Drawer(
      width: 275.w,
      shape: const Border(),
      backgroundColor: Colors.white,
      child: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(
            horizontal: 16.w, vertical: kIsWeb ? 15.w : 70.w),
        child: SingleChildScrollView(
          child: Wrap(
            spacing: 12.w,
            runSpacing: 24.w,
            children:
                Get.find<AppService>().shiPinTabs.asMap().entries.map((v) {
              return Builder(builder: (context) {
                return Container(
                  alignment: Alignment.center,
                  width: 114.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.w),
                      border: Border.all(
                          color: COLOR.hexColor(
                              controller.tabController.index == v.key
                                  ? '#f7585f'
                                  : '#979797'))),
                  child: Text(
                    v.value.classifyTitle,
                    style: TextStyle(
                        color: COLOR.hexColor(
                            controller.tabController.index == v.key
                                ? '#f7585f'
                                : '#979797'),
                        fontSize: 14.w),
                  ),
                ).onOpaqueTap(() {
                  controller.tabController.index = v.key;
                  controller.scaffoldKey.currentState?.closeEndDrawer();
                });
              });
            }).toList(),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appService = Get.find<AppService>();
    final bgColor = Styles.color.bgColor;
    final shiPinTabs = appService.shiPinTabs;
    return Scaffold(
      key: controller.scaffoldKey,
      endDrawer: _buildDraw(),
      body: SafeArea(
        child: Container(
          color: bgColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSearch().baseMarginHorizontal.paddingTop(4.w),
              _buildTabBar(shiPinTabs).baseMarginLt,
              Expanded(child: _buildTabBarView(shiPinTabs))
            ],
          ).baseMarginT,
        ),
      ),
    );
  }
}
