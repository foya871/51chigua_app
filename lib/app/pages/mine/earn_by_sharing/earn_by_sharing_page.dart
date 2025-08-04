import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/app_utils.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

import 'earn_by_sharing_page_controller.dart';

class EarnBySharingPage extends GetView<EarnBySharingPageController> {
  const EarnBySharingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _bodyView(),
    );
  }

  _bodyView() {
    return SingleChildScrollView(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildSharView(),
          _buildButton(),
          SizedBox(height: 36.w),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: const ImageView(
              AppImagePath.mine_shar_step,
              width: double.infinity,
              fit: BoxFit.fill,
            ),
          ),
        ],
      ),
    );
  }

  _buildSharView() {
    return Container(
      height: 484.w,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImagePath.mine_shar_bg),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 82.w),
          ImageView(
            AppImagePath.mine_shar_title,
            height: 48.w,
          ),
          SizedBox(height: 10.w),
          TextView(
            "明星黑料、网红流出、猎奇新闻 尽在51吃瓜",
            textSize: 14.w,
            textColor: COLOR.color_333333,
          ),
          SizedBox(height: 12.w),
          //分享的二维码
          Screenshot(
            controller: controller.screenshotController,
            child: Container(
              width: 314.w,
              height: 288.w,
              decoration: BoxDecoration(
                color: COLOR.white,
                borderRadius: BorderRadius.circular(12.w),
              ),
              alignment: Alignment.center,
              child: Column(
                children: [
                  SizedBox(height: 45.w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextView(
                        "我的推广码",
                        textSize: 18.w,
                        textColor: COLOR.color_333333,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: 10.w),
                      TextView(
                        "${controller.userService.user.inviteCode}",
                        textSize: 24.w,
                        textColor: COLOR.themeSelectedColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  SizedBox(height: 20.w),
                  Obx(
                    () => QrImageView(
                      padding: EdgeInsets.all(1.w),
                      data: controller.shareUrl.value,
                      size: 126.w,
                      backgroundColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 60.w),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildButton() {
    return Container(
      height: 42.w,
      margin: EdgeInsets.symmetric(horizontal: 32.w),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: InkWell(
              onTap: () {
                controller.onCaptureClick(
                    Get.context!, controller.screenshotController);
              },
              child: Container(
                height: 42.w,
                decoration: BoxDecoration(
                  color: COLOR.color_FF032B,
                  borderRadius: BorderRadius.circular(24.w),
                ),
                alignment: Alignment.center,
                child: TextView(
                  "保存图片",
                  textSize: 18.w,
                  textColor: COLOR.white,
                ),
              ),
            ),
          ),
          SizedBox(width: 20.w),
          Expanded(
            flex: 1,
            child: InkWell(
              onTap: () {
                AppUtils.copyToClipboard(controller.shareUrl.value);
              },
              child: Container(
                height: 42.w,
                decoration: BoxDecoration(
                  color: COLOR.color_FF032B,
                  borderRadius: BorderRadius.circular(24.w),
                ),
                alignment: Alignment.center,
                child: TextView(
                  "复制链接",
                  textSize: 18.w,
                  textColor: COLOR.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
