import 'package:chigua_app/app/model/mine/gold_model.dart';
import 'package:chigua_app/app/model/mine/zero_purchase_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:marqueer/marqueer.dart';

import '../tab_controller/tab_zero_cost_purchase_page_controller.dart';

class TabZeroCostPurchasePage
    extends GetView<TabZeroCostPurchasePageController> {
  const TabZeroCostPurchasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          //返现跳转
          _buildCashbackChallengeView(),
          //挑战公告
          _buildChallengeAnnouncementView(),
          SizedBox(height: 8.w),
          _buildBuyingOptionsView(),
          //下面都需要padding
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                // 购买按钮
                SizedBox(height: 50.w),

                ///暂时不要，后面再说
                // Obx(
                //   () => AppBgImageButtonView(
                //     height: 46.w,
                //     imageBg: AppImagePath.mine_member_buy_bg,
                //     fit: BoxFit.cover,
                //     borderRadius: BorderRadius.circular(23.w),
                //     text: "¥${controller.currentGold.value.price ?? 0} 立即购买",
                //     textSize: 16.w,
                //     textColor: COLOR.color_C06901,
                //     fontWeight: FontWeight.w500,
                //   ),
                // ),
                SizedBox(height: 24.w),
                _buildPaymentErrorMessage(),
                SizedBox(
                  width: double.infinity,
                  child: TextView(
                    "反馈属实赠送不顶额金币",
                    textSize: 14.w,
                    textAlign: TextAlign.center,
                    textColor: COLOR.color_999999,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildCashbackChallengeView() {
    return InkWell(
      onTap: () {
        if (controller.isCanChallenge.value) {
          Get.toNamed(Routes.mine_membership_center_cashback_challenge);
        }
      },
      child: Obx(
        () => Container(
          width: double.infinity,
          height: 82.w,
          margin: EdgeInsets.all(16.w),
          padding: EdgeInsets.only(bottom: 20.w),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(controller.isCanChallenge.value
                  ? AppImagePath.mine_0purchase_cashback_bg
                  : AppImagePath.mine_0purchase_cashback_bg_not),
              fit: BoxFit.fill,
            ),
            borderRadius: BorderRadius.circular(8.w),
          ),
          alignment: Alignment.bottomCenter,
          child: controller.isCanChallenge.value
              ? TextView(
                  "查看今日挑战",
                  textSize: 14.w,
                  textColor: COLOR.color_F8F8F8,
                  fontWeight: FontWeight.w500,
                )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }

  _buildChallengeAnnouncementView() {
    return Container(
      width: double.infinity,
      height: 36.w,
      color: COLOR.color_FFE6C9,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Obx(
        () => Row(
          children: [
            TextView(
              "已有:${Utils.numFmt(controller.completedsUser.value.totalUserNum ?? 0)}人完成挑战",
              textSize: 14.w,
              textColor: COLOR.color_E89311,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(width: 10.w),
            _buildMarqueerView(),
          ],
        ),
      ),
    );
  }

  _buildMarqueerView() {
    return Expanded(
      child: Obx(
        () => Marqueer.builder(
          pps: 15,
          itemCount: controller.completedsUserlist.length,
          direction: MarqueerDirection.ttb,
          restartAfterInteraction: false,
          autoStartAfter: const Duration(seconds: 1),
          itemBuilder: (_, index) {
            String nickName =
                controller.completedsUserlist[index].nickName ?? "";
            if (nickName.length > 2) {
              if ((controller.completedsUser.value.totalUserNum ?? 0) >=
                  100000) {
                nickName = "${nickName.substring(0, 1)}...";
              } else {
                nickName = "${nickName.substring(0, 2)}...";
              }
            }
            return SizedBox(
              height: 30.w,
              child: RichText(
                maxLines: 1,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "恭喜:$nickName完成任务获得",
                      style: TextStyle(
                        color: COLOR.color_E89311,
                        fontSize: 14.w,
                      ),
                    ),
                    TextSpan(
                      text: '现金奖励！',
                      style: TextStyle(
                        color: COLOR.color_F8435E,
                        fontSize: 14.w,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          separatorBuilder: (_, index) {
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  _buildBuyingOptionsView() {
    return Obx(
      () => ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.list.length,
        itemBuilder: (BuildContext context, int index) {
          return _itemBuyingOptionsView(controller.list[index]);
        },
      ),
    );
  }

  _itemBuyingOptionsView(ZeroPurchaseModel model) {
    return InkWell(
      onTap: () {
        controller.currentPurchase.value = model;
        controller.startBuy();
      },
      child: Container(
        width: double.infinity,
        height: 150.w,
        margin: EdgeInsets.symmetric(horizontal: 9.w, vertical: 8.w),
        alignment: Alignment.center,
        child: ImageView(
          model.image ?? "",
          width: double.infinity,
          height: 150.w,
          fit: BoxFit.fill,
          borderRadius: BorderRadius.circular(8.w),
        ),
        // child: Stack(
        //   alignment: Alignment.center,
        //   children: [
        //     ImageView(model.image ?? "",
        //         width: double.infinity,
        //         height: 150.w,
        //         fit: BoxFit.fill,
        //         borderRadius: BorderRadius.circular(8.w)),
        //     TextView(
        //       "${model.name}",
        //       textSize: 20.w,
        //       textColor: COLOR.color_F8F8F8,
        //       fontWeight: FontWeight.w500,
        //     ),
        //   ],
        // ),
      ),
    );
  }

  Widget _buildPaymentErrorMessage() {
    return SizedBox(
      width: double.infinity,
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(
            color: COLOR.color_999999,
            fontSize: 14.w,
          ),
          children: [
            const TextSpan(
              text: '支付中遇到支付问题，请联系',
            ),
            TextSpan(
              text: '在线客服',
              style: const TextStyle(
                color: COLOR.color_FF0201,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  kOnLineService();
                },
            ),
          ],
        ),
      ),
    );
  }
}
