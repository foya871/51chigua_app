import 'package:chigua_app/app/model/mine/cards_pack_model.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/app_bg_image_button_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../tab_controller/tab_card_pack_page_controller.dart';

class TabCardPackPage extends GetView<TabCardPackPageController> {
  const TabCardPackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: COLOR.color_F8F8F8,
      padding: EdgeInsets.all(16.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // 券种
            _buildCouponTypesView(),
            SizedBox(height: 16.w),
            _buildPurchaseView(),
          ],
        ),
      ),
    );
  }

  _buildCouponTypesView() {
    return Container(
      height: 90.w,
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: Row(
        children: [
          Obx(
            () => _itemCouponTypeView(
                "观影券", controller.userService.user.giveGoldWatchNum ?? 0),
          ),
          Container(
            height: 40.h,
            width: 1.w,
            color: COLOR.color_F4F4F4,
          ),
          Obx(
            () => _itemCouponTypeView(
                "游戏券", controller.userService.user.adultGameFreeNum ?? 0),
          ),
          Container(
            height: 40.h,
            width: 1.w,
            color: COLOR.color_F4F4F4,
          ),
          Obx(
            () => _itemCouponTypeView(
                "订阅券",
                (controller.userService.user.subscribesMonthNum ?? 0) +
                    (controller.userService.user.subscribesQuarterNum ?? 0) +
                    (controller.userService.user.subscribesYearNum ?? 0)),
          ),
          Container(
            height: 40.h,
            width: 1.w,
            color: COLOR.color_F4F4F4,
          ),
          Obx(
            () => _itemCouponTypeView(
                "约炮券", controller.userService.user.meetTicketsNum ?? 0),
          ),
        ],
      ),
    );
  }

  _itemCouponTypeView(String title, int count) {
    return Container(
      width: 90.w,
      padding: EdgeInsets.symmetric(vertical: 10.w),
      color: COLOR.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextView(
            title,
            textSize: 16.w,
            textColor: COLOR.color_333333,
          ),
          SizedBox(height: 15.h),
          TextView(
            "$count 张",
            textSize: 18.w,
            textColor: COLOR.color_333333,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }

  _buildPurchaseView() {
    return Column(
      children: [
        Obx(
          () => controller.movieTickets.isNotEmpty
              ? _buildItemPurchaseView("购买观影券", controller.movieTickets)
              : const SizedBox.shrink(),
        ),
        Obx(
          () => controller.gameCoupons.isNotEmpty
              ? _buildItemPurchaseView("购买游戏券", controller.gameCoupons)
              : const SizedBox.shrink(),
        ),
        Obx(
          () => controller.subscriptionCoupon.isNotEmpty
              ? _buildItemPurchaseView("购买订阅券", controller.subscriptionCoupon)
              : const SizedBox.shrink(),
        ),
        Obx(
          () => controller.hookupCoupon.isNotEmpty
              ? _buildItemPurchaseView("购买约炮券", controller.hookupCoupon)
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  _buildItemPurchaseView(String title, List<CardsPackModel> list) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          title,
          textSize: 16.w,
          textAlign: TextAlign.start,
          textColor: COLOR.color_333333,
        ),
        SizedBox(height: 16.h),
        ListView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: list.length,
          itemBuilder: (BuildContext context, int index) {
            return InkWell(
              onTap: () {
                SmartDialog.show(
                  clickMaskDismiss: false,
                  builder: (context) => _dialogView(list[index]),
                );
              },
              child: _itemPurchaseView(list[index]),
            );
          },
        ),
      ],
    );
  }

  _itemPurchaseView(CardsPackModel model) {
    return Container(
      height: 112.h,
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImagePath.mine_purchase_default),
          fit: BoxFit.fill,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: TextView(
              "${model.price ?? 0} 金币",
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
            flex: 3,
            child: TextView(
              "${model.desc}",
              textSize: 16.w,
              textColor: COLOR.color_333333,
            ),
          ),
        ],
      ),
    );
  }

  _dialogView(CardsPackModel model) {
    return Container(
      height: 260.h,
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 50.w),
      padding: EdgeInsets.symmetric(horizontal: 25.w),
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: BorderRadius.circular(12.w),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextView(
            "${model.price ?? 0} 金币购买",
            textSize: 18.w,
            textColor: COLOR.black,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: 20.h),
          TextView(
            "${model.desc}",
            textSize: 16.w,
            textColor: COLOR.black,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 70.h),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: InkWell(
                  onTap: () {
                    SmartDialog.dismiss();
                  },
                  child: Container(
                    height: 41.h,
                    decoration: BoxDecoration(
                      color: COLOR.color_F0F0F0,
                      borderRadius: BorderRadius.circular(22.w),
                    ),
                    alignment: Alignment.center,
                    child: TextView(
                      "取消",
                      textSize: 16.w,
                      textColor: COLOR.color_333333,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 18.w),
              Expanded(
                flex: 1,
                child: InkWell(
                  onTap: () async {
                    await controller.cardCoupons(model.couponsId ?? 0);
                    SmartDialog.dismiss();
                  },
                  child: AppBgImageButtonView(
                    width: double.infinity,
                    height: 41.h,
                    imageBg: AppImagePath.mine_button_bg,
                    fit: BoxFit.cover,
                    borderRadius: BorderRadius.circular(23.w),
                    text: "购买",
                    textColor: COLOR.white,
                    textSize: 16.w,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
