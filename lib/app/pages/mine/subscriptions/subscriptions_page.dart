import 'package:chigua_app/app/model/mine/my_subscribe_model.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/app_bar/app_bar_view.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/components/subscription_renewal/subscription_renewal_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'subscriptions_page_controller.dart';

class SubscriptionsPage extends GetView<SubscriptionsPageController> {
  const SubscriptionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: const AppBarView(
        titleText: "我的订阅",
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      margin: EdgeInsets.all(16.w),
      child: KeepAliveWrapper(
        child: BaseRefreshWidget(
          controller,
          child: PagedListView<int, MySubscribeModel>(
            pagingController: controller.pagingController,
            builderDelegate: PagedChildBuilderDelegate<MySubscribeModel>(
                firstPageProgressIndicatorBuilder: (context) =>
                    const SizedBox.shrink(),
                newPageProgressIndicatorBuilder: (context) =>
                    const SizedBox.shrink(),
                noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                noItemsFoundIndicatorBuilder: (context) => const NoData(),
                itemBuilder: (context, value, index) {
                  return _buildItemSubscribeView(value);
                }),
          ),
        ),
      ),
    );
  }

  _buildItemSubscribeView(MySubscribeModel model) {
    return Container(
      margin: EdgeInsets.all(8.w),
      padding: EdgeInsets.all(10.w),
      color: COLOR.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            model.bloggerLogo ?? "",
            width: 48.w,
            height: 48.w,
            fit: BoxFit.cover,
            borderRadius: BorderRadius.circular(24.w),
          ),
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.only(left: 12.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    model.bloggerNickName ?? "",
                    textColor: COLOR.color_333333,
                    textSize: 16.w,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 3.w),
                  TextView(
                    "订间到期时间:${model.expiredTime.toString().substring(0, 19).replaceAll("T", " ")}",
                    textColor: COLOR.color_959595,
                    textSize: 12.w,
                    textAlign: TextAlign.start,
                    maxLines: 1,
                  ),
                ],
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Get.bottomSheet(
                isScrollControlled: true,
                SubscriptionRenewalView(
                  userId: model.bloggerId ?? 0,
                  height: 450.w,
                  callBack: (isSuccess) {
                    controller.getMySubscribe(isRefresh: true);
                  },
                ),
              );
            },
            child: Container(
              width: 84.w,
              height: 32.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.w),
                border: Border.all(
                  color: COLOR.color_FF0331,
                  width: 1.w,
                ),
              ),
              child: TextView(
                "续费",
                textSize: 12.w,
                textColor: COLOR.color_FF0331,
              ),
            ),
          )
        ],
      ),
    );
  }
}
