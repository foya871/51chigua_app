import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:chigua_app/common/components/app_bg_image_button_view.dart';
import 'package:chigua_app/generate/app_image_path.dart';

import 'subscriptions_renewal_view_controller.dart';

class SubscriptionRenewalView extends StatefulWidget {
  final int userId;
  final double? height;
  final Function(bool)? callBack;
  final Function()? closeCallBack; //关闭

  const SubscriptionRenewalView({
    super.key,
    required this.userId,
    this.height,
    this.callBack,
    this.closeCallBack,
  });

  @override
  State<SubscriptionRenewalView> createState() =>
      _SubscriptionRenewalViewState();
}

class _SubscriptionRenewalViewState extends State<SubscriptionRenewalView> {
  final SubscriptionsRenewalViewController controller =
      Get.put(SubscriptionsRenewalViewController());

  @override
  Widget build(BuildContext context) {
    return _bottomSheetSubscriptionRenewal(); // 传入适合的高度
  }

  /// 创建底部弹窗内容
  Widget _bottomSheetSubscriptionRenewal() {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        height: widget.height ?? 450.w,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(17.w),
            topRight: Radius.circular(17.w),
          ),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 标题
            Container(
              width: double.infinity,
              height: 25.w,
              margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: SizedBox(
                      width: 16.w,
                    ),
                  ),
                  Expanded(
                    child: TextView(
                      "订阅续费",
                      textSize: 19.w,
                      textColor: COLOR.color_333333,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Get.back();
                      widget.closeCallBack?.call();
                    },
                    child: Icon(
                      Icons.close,
                      size: 24.w,
                      color: COLOR.color_999999,
                    ),
                  ),
                ],
              ),
            ),
            // 月卡，季卡，年卡
            Obx(() => _itemSubscriptionRenewalView("月卡",
                controller.subscribeConfig.value.monthTicketPrice ?? 0, 1)),
            Obx(() => _itemSubscriptionRenewalView("季卡",
                controller.subscribeConfig.value.seasonTicketPrice ?? 0, 2)),
            Obx(() => _itemSubscriptionRenewalView("年卡",
                controller.subscribeConfig.value.yearTicketPrice ?? 0, 3)),
            SizedBox(height: 10.w),
            TextView(
              "订阅说明：",
              textSize: 14.w,
              textColor: COLOR.color_FF0201,
              fontWeight: FontWeight.w600,
            ),
            TextView(
              "订阅以后截止订阅时间到期内，可免费解锁该UP主所有发布的帖子",
              textSize: 14.w,
              textColor: COLOR.color_999999,
              textAlign: TextAlign.start,
            ),
            Obx(
              () => TextView(
                controller.getSubscribeVoucherHint(),
                textSize: 14.w,
                textColor: COLOR.color_FF0201,
              ),
            ),
            SizedBox(height: 20.w),
            // 立即续订按钮
            InkWell(
              onTap: () async {
                if (controller.isCanClick.value) {
                  final response =
                      await controller.startSubscribe(widget.userId);
                  widget.callBack?.call(response);
                } else {
                  // 前去充值
                  Get.toMembershipCenter(tabIndex: 1);
                }
              },
              child: Obx(
                () => AppBgImageButtonView(
                  width: double.infinity,
                  height: 46.w,
                  imageBg: controller.isCanClick.value
                      ? AppImagePath.mine_button_bg
                      : AppImagePath.mine_button_unclick_bg,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(23.w),
                  text: controller.isCanClick.value ? "立即续订" : "可用金币不足，点击前往充值",
                  textColor: COLOR.white,
                  textSize: 16.w,
                ),
              ),
            ),
            SizedBox(height: 20.w),
          ],
        ),
      ),
    );
  }

  /// 创建单个订阅项的视图
  Widget _itemSubscriptionRenewalView(
      String type, int price, int subscriptionType) {
    bool isSelected =
        controller.selectedSubscriptionType.value == subscriptionType;
    return InkWell(
      onTap: () => setState(() {
        controller.selectedSubscriptionType.value = subscriptionType;
        controller.getIsClick();
      }),
      child: Container(
        height: 60.w,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextView(
              type,
              textColor: COLOR.black,
              textSize: 16.w,
              fontWeight: FontWeight.w500,
            ),
            Expanded(
              child: TextView(
                "$price金币",
                textColor: COLOR.color_FF9F00,
                textSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            isSelected
                ? Icon(
                    Icons.check_circle,
                    color: COLOR.color_FF032B,
                    size: 20.w,
                  )
                : SizedBox(width: 20.w, height: 20.w),
          ],
        ),
      ),
    );
  }
}
