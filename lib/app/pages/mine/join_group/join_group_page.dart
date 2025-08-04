import 'package:chigua_app/app/model/common_image_title_model.dart';
import 'package:chigua_app/app/model/mine/official_community_model.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/app_bar/app_bar_view.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'join_group_page_controller.dart';

class JoinGroupPage extends GetView<JoinGroupPageController> {
  const JoinGroupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: const AppBarView(
        iconTheme: IconThemeData(color: COLOR.color_666666),
        titleText: "加群开车",
      ),
      body: _bodyViews(),
    );
  }

  Widget _bodyViews() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      margin: EdgeInsets.all(16.w),
      child: BaseRefreshWidget(
        controller,
        child: PagedGridView(
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          pagingController: controller.pagingController,
          builderDelegate: PagedChildBuilderDelegate<OfficialCommunityModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) {
              return InkWell(
                onTap: () {
                  if (value.link.toString().isNotEmpty) {
                    jumpExternalAddress(value.link ?? "", null);
                  }
                },
                child: _buildItemGroupView(value),
              );
            },
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14.w,
            crossAxisSpacing: 14.w,
          ),
        ),
      ),
    );
  }

  _buildItemGroupView(OfficialCommunityModel model) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.w),
        color: COLOR.white,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageView(
            controller.getImageType(model),
            width: 60.w,
            height: 60.w,
          ),
          SizedBox(height: 10.w),
          TextView(
            model.name ?? "",
            textSize: 16.w,
            textColor: COLOR.color_333333,
          ),
        ],
      ),
    );
  }
}
