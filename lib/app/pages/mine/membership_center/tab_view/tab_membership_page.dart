import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../../common/components/app_bg_image_button_view.dart';
import '../../../../../common/components/image_view.dart';
import '../../../../../common/components/keep_alive_wrapper.dart';
import '../../../../../common/components/text_view.dart';
import '../../../../../common/utils/extension.dart';
import '../../../../model/mine/vip_card_model.dart';
import '../../../../../common/utils/color.dart';
import '../tab_controller/tab_membership_page_controller.dart';

class TabMembershipPage extends StatefulWidget {
  final double? height;
  final bool isPaddingBottom;
  final Color? bgColor;

  const TabMembershipPage(
      {super.key, this.height, this.isPaddingBottom = false, this.bgColor});

  @override
  State<TabMembershipPage> createState() => _TabMembershipPageState();
}

class _TabMembershipPageState extends State<TabMembershipPage> {
  final controller = Get.put(TabMembershipPageController());

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: Container(
        height: widget.height,
        color: widget.bgColor ?? COLOR.color_F8F8F8,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: widget.isPaddingBottom
                    ? EdgeInsets.only(bottom: 80.w)
                    : EdgeInsets.zero,
                child: Column(
                  children: [
                    SizedBox(height: 16.w),
                    _buildMemberCardView(),
                    SizedBox(height: 10.w),
                    _buildHintView("请选择会员卡类型"),
                    SizedBox(height: 10.w),
                    _buildMemberCardTypeView(context),
                    SizedBox(height: 16.w),
                    _buildHintView("会员卡特权"),
                    Obx(
                      () => controller.currentRightsDesc.isEmpty
                          ? const SizedBox.shrink()
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              padding: EdgeInsets.symmetric(vertical: 16.w),
                              itemCount: controller.currentRightsDesc.length,
                              itemBuilder: (BuildContext context, int index) {
                                return _buildMemberCardDirectionsView(
                                    controller.currentRightsDesc[index]);
                              },
                            ),
                    ),
                    SizedBox(height: 60.w),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 20,
              child: Obx(
                () => AppBgImageButtonView(
                  width: 300.w,
                  height: 46.w,
                  imageBg: AppImagePath.mine_member_buy_bg,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(23.w),
                  text:
                      "¥${controller.currentVipCardModel.value.disPrice?.toInt() ?? 0} 立即购买",
                  textSize: 24.w,
                  textColor: COLOR.color_C06901,
                  fontWeight: FontWeight.w500,
                ).onTap(controller.onTapBuy),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _buildMemberCardView() {
    return SizedBox(
      height: 186.w,
      child: Stack(
        children: [
          Obx(
            () => ImageView(
              controller.currentVipCardModel.value.activityImg == null ||
                      controller.currentVipCardModel.value.activityImg
                              .toString()
                              .trim() ==
                          "" ||
                      controller.currentVipCardModel.value.activityImg
                              .toString()
                              .trim()
                              .toLowerCase() ==
                          "null"
                  ? controller.getCardType(
                      controller.currentVipCardModel.value.cardType ?? 0)
                  : controller.currentVipCardModel.value.activityImg ?? "",
              fit: BoxFit.fill,
            ),
          ),
          Obx(() => (controller.currentVipCardModel.value.expiredTime ?? 0) > 0
              ? Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    height: 30.w,
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          AppImagePath.mine_member_card_new_bg,
                        ),
                        fit: BoxFit.fill,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: TextView(
                      "新人折扣：${controller.countdowns[controller.currentIndex.value]}",
                      textColor: COLOR.white,
                      textSize: 14.w,
                    ),
                  ),
                )
              : const SizedBox.shrink()),
        ],
      ),
    );
  }

  _buildHintView(String content) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Divider(
            color: COLOR.color_333333,
            height: 1.w,
          ),
        ),
        Expanded(
          flex: 3,
          child: TextView(
            content,
            textSize: 16.w,
            textColor: COLOR.color_333333,
            fontWeight: FontWeight.w700,
          ),
        ),
        Expanded(
          flex: 2,
          child: Divider(
            color: COLOR.color_333333,
            height: 1.w,
          ),
        ),
      ],
    );
  }

  _buildMemberCardTypeView(BuildContext context) {
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: Obx(
        () => GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 15,
            childAspectRatio: 1.75 / 1,
          ),
          itemCount: controller.list.length,
          itemBuilder: (BuildContext context, int index) {
            return Obx(
              () => _itemCardTypeView(
                controller.list[index],
                controller.currentVipCardModel.value == controller.list[index],
                index,
              ),
            );
          },
        ),
      ),
    );
  }

  _itemCardTypeView(VipCardModel model, bool isSelected, int index) {
    return InkWell(
      onTap: () {
        controller.currentIndex.value = index;
        controller.currentVipCardModel.value = model;
        controller.currentRightsDesc.value = model.rightsDesc ?? [];
      },
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(isSelected
                ? AppImagePath.mine_member_type_checked_bg
                : AppImagePath.mine_member_type_normal_bg),
            fit: BoxFit.fill,
          ),
          borderRadius: BorderRadius.circular(8.w),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextView(
              "¥ ${model.disPrice?.toInt() ?? 0}",
              textSize: 20.w,
              textColor: COLOR.color_58250C,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 5.w),
            TextView(
              model.cardName ?? "",
              textSize: 12.w,
              textColor: COLOR.color_333333,
              fontWeight: FontWeight.w500,
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }

  _buildMemberCardDirectionsView(RightsDesc desc) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            desc.title ?? "",
            textSize: 14.w,
            textColor: COLOR.black,
            textAlign: TextAlign.start,
            fontWeight: FontWeight.w600,
          ),
          TextView(
            desc.desc ?? "",
            textSize: 14.w,
            textAlign: TextAlign.start,
            textColor: COLOR.color_999999,
          ),
          SizedBox(height: 16.w),
        ],
      ),
    );
  }
}
