import 'package:chigua_app/app/model/community/community_model.dart';
import 'package:chigua_app/app/pages/community/views/community_person_cell.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'dynamic_page_controller.dart';

class DynamicPage extends GetView<DynamicPageController> {
  const DynamicPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: AppBar(
        backgroundColor: COLOR.white,
        title: const TextView("动态"),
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
      body: PageView(
        controller: controller.pageController,
        children: [
          _buildContentView(0), // 已通过
          _buildContentView(1), // 审核中
          _buildContentView(2), // 未通过
        ],
      ),
    );
  }

  Widget _buildContentView(int tabIndex) {
    return KeepAliveWrapper(
      child: BaseRefreshWidget(
        controller,
        child: Padding(
          padding: EdgeInsets.only(top: 6.w),
          child: PagedListView<int, CommunityModel>(
            addAutomaticKeepAlives: true,
            pagingController: controller.pagingControllers[tabIndex]!,
            builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) => Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.w),
                child: CommunityPersonCell(
                  data: item,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
