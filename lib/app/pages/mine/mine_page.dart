import 'package:chigua_app/app/model/mine_advanced_features_model.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:chigua_app/common/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'mine_page_controller.dart';

class MinePage extends GetView<MinePageController> {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: double.infinity,
      height: double.infinity,
      color: COLOR.color_F2F5FC,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: MediaQuery.of(context).padding.top,
              color: COLOR.white,
            ),
            //消息中心和设置
            _buidlActions(),
            //个人信息
            _buildUserProfile(),
            //动态、关注、粉丝
            _buildDynamicFollowAndFans(),
            SizedBox(height: 8.w),
            //会员中心、钱包
            _buildMembershipAndWallet(),
            SizedBox(height: 8.w),
            //订阅、喜欢、购买、历史、卡包
            _buildUserInteractions(),
            SizedBox(height: 8.w),
            //Ai换脸、更换图标、在线客服、分享赚钱、下载记录、精品应用、加群开车、官方商务
            Container(
              height: 60.w,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              color: COLOR.white,
              child: _buildItemAdvancedFeatures(
                AppImagePath.mine_ai_face_changing,
                "Ai换脸",
                "",
                true,
                textView: Obx(
                  () => TextView(
                    "当前剩余次数：${controller.userService.user.aiNum ?? 0}",
                    textSize: 12.w,
                    textColor: COLOR.color_444444,
                  ),
                ),
              ),
            ),
            _buildAdvancedFeatures(),
            SizedBox(height: 8.w),
          ],
        ),
      ),
    ));
  }

  Widget _buidlActions() {
    return Container(
      color: COLOR.white,
      child: Row(
        children: [
          const Expanded(child: SizedBox()),
          IconButton(
            onPressed: () => controller.onClick("消息中心"),
            icon: SizedBox(
              width: 28.w,
              height: 28.w,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ImageView(
                    AppImagePath.mine_message,
                    width: 24.w,
                    height: 24.w,
                  ),
                  Obx(
                    () => Positioned(
                      top: 0.w,
                      right: 1.w,
                      child:
                          (controller.userService.user.noticeNotReadNum ?? 0) >
                                  0
                              ? Container(
                                  width: 8.w, // 圆点的直径
                                  height: 8.w, // 圆点的直径
                                  decoration: const BoxDecoration(
                                    color: COLOR.color_FF0331, // 红色圆点
                                    shape: BoxShape.circle, // 设置为圆形
                                  ),
                                )
                              : const SizedBox.shrink(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: () => controller.onClick("设置"),
            icon: ImageView(
              AppImagePath.mine_setting,
              width: 24.w,
              height: 24.w,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserProfile() {
    return Container(
      color: COLOR.white,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Obx(
            () => ImageView(
              controller.userService.user.logo ?? "",
              width: 80.w,
              height: 80.w,
              borderRadius: BorderRadius.circular(40.w),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 15.w),
              alignment: Alignment.centerLeft,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Obx(
                        () => TextView(
                          '${controller.userService.user.nickName}',
                          textColor: COLOR.color_333333,
                          textSize: 22.w,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 5.w),
                      Obx(
                        () => AppUtils.getUserVipType(
                                    controller.userService.user.vipType ?? 0)
                                .isEmpty
                            ? const SizedBox.shrink()
                            : ImageView(
                                AppUtils.getUserVipType(
                                    controller.userService.user.vipType ?? 0),
                                width: 60.w,
                                height: 20.w,
                                fit: BoxFit.contain,
                              ),
                      ),
                    ],
                  ),
                  SizedBox(height: 7.w),
                  Obx(
                    () => TextView(
                      'ID：${controller.userService.user.userId}',
                      textColor: COLOR.color_ACACB8,
                      textSize: 13.w,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Obx(
            () => controller.userService.user.account == null ||
                    controller.userService.user.account.toString().trim() ==
                        "" ||
                    controller.userService.user.account
                            .toString()
                            .trim()
                            .toLowerCase() ==
                        "null"
                ? InkWell(
                    onTap: () => controller.onClick("登陆"),
                    child: Row(
                      children: [
                        TextView(
                          "登陆",
                          textColor: COLOR.color_FF0331,
                          textSize: 12.w,
                        ),
                        Icon(
                          Icons.chevron_right_outlined,
                          size: 20.w,
                          color: COLOR.color_ACACB8,
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildDynamicFollowAndFans() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.5.w),
      color: COLOR.white,
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Obx(
              () => _buildItemDynamicFollowAndFans(
                  controller.userService.user.dynNum ?? 0, "动态"),
            ),
          ),
          Container(
            height: 26.w,
            width: 1.w,
            color: COLOR.color_E7E7E7,
          ),
          Expanded(
            flex: 1,
            child: Obx(
              () => _buildItemDynamicFollowAndFans(
                  controller.userService.user.ua ?? 0, "关注"),
            ),
          ),
          Container(
            height: 26.w,
            width: 1.w,
            color: COLOR.color_E7E7E7,
          ),
          Expanded(
            flex: 1,
            child: Obx(
              () => _buildItemDynamicFollowAndFans(
                  controller.userService.user.bu ?? 0, "粉丝"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemDynamicFollowAndFans(int number, String title) {
    return InkWell(
      onTap: () => controller.onClick(title),
      child: Column(
        children: [
          TextView(
            "$number",
            textColor: COLOR.color_333333,
            textSize: 20.w,
            fontWeight: FontWeight.w500,
          ),
          TextView(
            title,
            textColor: COLOR.color_ACACB8,
            textSize: 14.w,
          ),
        ],
      ),
    );
  }

  Widget _buildMembershipAndWallet() {
    return Container(
      color: COLOR.white,
      padding: EdgeInsets.all(16.w),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: InkWell(
              onTap: () => controller.onClick("会员中心"),
              child: Obx(
                () => Container(
                  height: 72.w,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(controller.userService.isVIP
                          ? AppImagePath.mine_membership_center_update
                          : AppImagePath.mine_membership_center),
                      fit: BoxFit.fill,
                    ),
                  ),
                  alignment: Alignment.bottomCenter,
                  padding:
                      EdgeInsets.only(bottom: 8.w, left: 12.w, right: 12.w),
                  child: controller.userService.isVIP
                      ? SizedBox(
                          width: double.infinity,
                          child: TextView(
                            "会员到期时间：${controller.userService.user.expiredVip.toString().substring(0, 10)}",
                            textSize: 12.w,
                            textColor: COLOR.color_8F7676,
                            textAlign: TextAlign.start,
                          ),
                        )
                      : Row(
                          children: [
                            TextView(
                              '剩余观看次数${(controller.userService.user.freeWatches ?? 0) == -1 ? 9999 : ((controller.userService.user.freeWatches ?? 0) - (controller.userService.user.watched ?? 0))}',
                              textSize: 12.w,
                              textColor: COLOR.color_8F7676,
                              textAlign: TextAlign.start,
                            ),
                            Expanded(
                              child: TextView(
                                '金币视频观看次数${controller.userService.user.goldWatchNum ?? 0}',
                                textSize: 12.w,
                                textColor: COLOR.color_8F7676,
                                textAlign: TextAlign.end,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            flex: 1,
            child: InkWell(
              onTap: () => controller.onClick("钱包"),
              child: ImageView(
                AppImagePath.mine_wallet,
                height: 72.w,
                fit: BoxFit.fill,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserInteractions() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.w),
      color: COLOR.white,
      child: GridView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
        ),
        itemCount: controller.userInteractionsLists.length,
        itemBuilder: (BuildContext context, int index) {
          return InkWell(
            onTap: () => controller
                .onClick(controller.userInteractionsLists[index].title ?? ""),
            child: ImageView(
              controller.userInteractionsLists[index].imagePath ?? "",
              width: 62.w,
              height: 62.w,
            ),
          );
        },
      ),
    );
  }

  Widget _buildAdvancedFeatures() {
    return Container(
      padding: EdgeInsets.only(top: 0, bottom: 10.w, left: 16.w, right: 16.w),
      color: COLOR.white,
      child: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.mineAdvancedFeaturesLists.length,
        itemBuilder: (BuildContext context, int index) {
          return _buildItemAdvancedFeatures(
            controller.mineAdvancedFeaturesLists[index].imagePath ?? "",
            controller.mineAdvancedFeaturesLists[index].title ?? "",
            controller.mineAdvancedFeaturesLists[index].describe ?? "",
            index != controller.mineAdvancedFeaturesLists.length - 1,
          );
        },
      ),
    );
  }

  _buildItemAdvancedFeatures(
      String imagePath, String title, String describe, bool isShowLine,
      {Widget? textView}) {
    return SizedBox(
      height: 60.w,
      child: InkWell(
        onTap: () => controller.onClick(title),
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  ImageView(
                    imagePath,
                    width: 22.w,
                    height: 22.w,
                  ),
                  SizedBox(width: 18.5.w),
                  TextView(
                    title,
                    textSize: 12.w,
                    textColor: COLOR.color_444444,
                  ),
                  Expanded(
                    child: Container(
                      alignment: Alignment.centerRight,
                      child: textView ??
                          TextView(
                            describe,
                            textSize: 12.w,
                            textColor: COLOR.color_444444,
                          ),
                    ),
                  ),
                  SizedBox(width: 18.5.w),
                  Icon(
                    Icons.chevron_right,
                    size: 16.w,
                    color: COLOR.black,
                  ),
                ],
              ),
            ),
            isShowLine
                ? Divider(
                    color: COLOR.color_F0F0F0,
                    height: 1.h,
                  )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
