import 'package:chigua_app/app/model/mine/balance_details_model.dart';
import 'package:chigua_app/app/model/mine/fans_follower_model.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_controller/balance_details_page_controller.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/app_bar/app_bar_view.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class BalanceDetailsPage extends GetView<BalanceDetailsPageController> {
  const BalanceDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: const AppBarView(
        backgroundColor: COLOR.white,
        titleText: "余额明细",
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return BaseRefreshWidget(
      controller,
      child: PagedListView<int, BalanceDetailsModel>(
        pagingController: controller.pagingController,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        builderDelegate: PagedChildBuilderDelegate<BalanceDetailsModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) {
            return _buildItemRecordView(value);
          },
        ),
      ),
    );
  }

  _buildItemRecordView(BalanceDetailsModel value) {
    return Container(
      height: 80.w,
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: BorderRadius.circular(6.w),
      ),
      margin: EdgeInsets.only(bottom: 15.w),
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 15.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            AppImagePath.mine_balance_detail,
            width: 36.w,
            height: 36.w,
          ),
          SizedBox(width: 6.w),
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextView(
                        "${value.title}",
                        textSize: 16.w,
                        textColor: COLOR.black,
                        textAlign: TextAlign.left,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextView(
                      "${value.mark == 1 ? "+" : "-"}${value.amount ?? 0.0}元",
                      textSize: 10.w,
                      textColor: COLOR.black,
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
                SizedBox(height: 5.w),
                Row(
                  children: [
                    Expanded(
                      child: TextView(
                        "订单编号：${value.tradeNo}",
                        textSize: 11.w,
                        textColor: COLOR.color_666666,
                        maxLines: 1,
                        textAlign: TextAlign.left,
                      ),
                    ),
                    TextView(
                      value.updatedAt
                          .toString()
                          .substring(0, 16)
                          .replaceAll("T", " "),
                      textSize: 11.w,
                      textColor: COLOR.color_666666,
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
