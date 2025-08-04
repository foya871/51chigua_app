import 'package:chigua_app/app/model/mine/gold_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/app_bg_image_button_view.dart';
import 'package:chigua_app/common/components/dialog.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../tab_controller/tab_wallet_page_controller.dart';

class TabWalletPage extends GetView<TabWalletPageController> {
  const TabWalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: COLOR.color_F8F8F8,
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 余额
              _buildBalanceView(),
              // 选择充值金额
              SizedBox(height: 16.w),
              TextView(
                "选择充值金额",
                textSize: 16.w,
                textColor: COLOR.color_333333,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 16.w),
              _buildRechargeOptionsView(),
              SizedBox(height: 40.w),
              // SizedBox(height: 24.w),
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
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        margin: EdgeInsets.only(left: 15.w, right: 15.w, bottom: 40.w),
        child: Obx(
          () => InkWell(
            onTap: () => controller.onTapBuy(),
            child: AppBgImageButtonView(
              height: 50.w,
              imageBg: AppImagePath.mine_member_buy_bg,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(23.w),
              text: "¥${controller.currentGold.value.price?.toInt() ?? 0} 立即购买",
              textSize: 24.w,
              textColor: COLOR.color_C06901,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  _buildBalanceView() {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Obx(
              () => _buildItemBalanceView(
                "当前余额（金币）",
                "${controller.userService.assets.gold ?? 0}",
                "余额明细",
                () {
                  Get.toNamed(Routes.mine_balance_details);
                },
              ),
            ),
          ),
          Container(
            height: 60.w,
            width: 1.w,
            color: COLOR.color_999999,
          ),
          Expanded(
            flex: 1,
            child: Obx(
              () => _buildItemBalanceView(
                "收益余额（金币）",
                "${controller.userService.assets.subscribeIncome ?? 0}",
                "收益提现",
                () {
                  showToast("请联系在线客服");
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildItemBalanceView(
      String title, String amount, String hint, VoidCallback onTap) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 30.w),
        TextView(
          title,
          textSize: 14.w,
          textColor: COLOR.color_333333,
        ),
        SizedBox(height: 20.w),
        TextView(
          amount,
          textSize: 24.w,
          textColor: COLOR.color_333333,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(height: 15.w),
        TextView(
          hint,
          textSize: 13.w,
          textColor: COLOR.color_999999,
        ).onTap(onTap),
        SizedBox(height: 25.w),
      ],
    );
  }

  _buildRechargeOptionsView() {
    return Obx(
      () => ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.list.length,
        itemBuilder: (BuildContext context, int index) {
          return Obx(
            () => _itemRechargeOptionsView(
              controller.list[index],
              controller.currentGold.value == controller.list[index],
            ),
          );
        },
      ),
    );
  }

  _itemRechargeOptionsView(GoldModel model, bool isSelected) {
    return InkWell(
      onTap: () {
        controller.currentGold.value = model;
      },
      child: Container(
        height: 80.h,
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: isSelected ? COLOR.color_F5CFAB : COLOR.white,
          border: Border.all(
            color: COLOR.color_F5CFAB,
            width: 1.w,
          ),
          borderRadius: BorderRadius.circular(8.w),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: TextView(
                "¥ ${model.price?.toInt() ?? 0}",
                textSize: 26.w,
                textColor: COLOR.color_59210C,
                fontWeight: FontWeight.w600,
              ),
            ),
            Container(
              height: 20.h,
              width: 1.w,
              color: COLOR.color_999999,
            ),
            Expanded(
              flex: 2,
              child: TextView(
                "${model.desc}",
                textSize: 16.w,
                textColor: COLOR.color_333333,
              ),
            ),
          ],
        ),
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
