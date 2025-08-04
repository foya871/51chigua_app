import 'package:chigua_app/app/model/mine/fans_follower_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/app_bar/app_bar_view.dart';
import 'package:chigua_app/common/components/app_bg_image_button_view.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'followers_fans_page_controller.dart';

class FollowersFansPage extends GetView<FollowersFansPageController> {
  const FollowersFansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: AppBarView(
        titleWidget: Obx(() => TextView(controller.title.value)),
        isShowBottomLine: true,
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      margin: EdgeInsets.all(16.w),
      child: BaseRefreshWidget(
        controller,
        child: PagedListView<int, FansFollowerModel>(
          pagingController: controller.pagingController,
          builderDelegate: PagedChildBuilderDelegate<FansFollowerModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) {
              return _buildItemFollowersFansView(value);
            },
          ),
        ),
      ),
    );
  }

  _buildItemFollowersFansView(FansFollowerModel model) {
    return InkWell(
      onTap: () {
        Get.toBloggerDetail(userId: model.userId ?? 0);
      },
      child: Container(
        padding: EdgeInsets.all(10.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImageView(
              model.logo ?? "",
              width: 48.w,
              height: 48.w,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(24.w),
            ),
            Expanded(
              child: Container(
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: TextView(
                  model.nickName ?? "",
                  textColor: COLOR.color_333333,
                  textSize: 15.w,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            InkWell(
              onTap: () {
                controller.followersOrCanelFollowers(
                    model.userId, model.attention);
              },
              child: AppBgImageButtonView(
                width: 88.w,
                height: 32.w,
                imageBg: controller.title.value == "我的关注"
                    ? AppImagePath.mine_button_unclick_bg
                    : model.attention == true
                        ? AppImagePath.mine_button_unclick_bg
                        : AppImagePath.mine_button_bg,
                fit: BoxFit.cover,
                borderRadius: BorderRadius.circular(16.w),
                text: controller.title.value == "我的关注"
                    ? "取消关注"
                    : model.attention == true
                        ? "取消关注"
                        : "关注",
                textColor: COLOR.white,
                textSize: 12.w,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
