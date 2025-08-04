import 'package:chigua_app/app/model/mine_advanced_features_model.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/app_bar/app_bar_view.dart';
import 'package:chigua_app/common/components/app_bg_image_button_view.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/text_field_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'settings_page_controller.dart';

class SettingsPage extends GetView<SettingsPageController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: const AppBarView(
        titleText: "设置",
        backgroundColor: COLOR.white,
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            SizedBox(height: 20.w),
            //头像
            Obx(
              () => ImageView(
                controller.avatarPath.value.isNotEmpty
                    ? controller.avatarPath.value
                    : controller.userService.user.logo ?? "",
                width: 100.w,
                height: 100.w,
                borderRadius: BorderRadius.circular(50.w),
              ),
            ),
            SizedBox(height: 10.w),
            TextButton(
              onPressed: () => controller.onClick("修改头像"),
              child: TextView(
                "修改头像",
                textSize: 20.w,
                textColor: COLOR.color_333333,
              ),
            ),
            Divider(
              color: COLOR.color_F0F0F0,
              thickness: 1.w,
            ),
            //用户名
            _buildItemInputView(),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: controller.mineAdvancedFeaturesLists.length,
              itemBuilder: (BuildContext context, int index) {
                return _buildItemAdvancedFeatures(
                    controller.mineAdvancedFeaturesLists[index]);
              },
            ),
            SizedBox(height: 30.w),
            TextView(
              "官方最新地址",
              textSize: 16.w,
              textColor: COLOR.black,
              fontWeight: FontWeight.w500,
            ),
            Obx(
              () => TextView(
                controller.domainPath.value,
                textSize: 16.w,
                textColor: COLOR.black,
              ),
            ),
            InkWell(
              onTap: () => controller.onClick("复制地址"),
              child: TextView(
                "复制地址",
                textSize: 16.w,
                textColor: COLOR.themeSelectedColor,
                textDecoration: TextDecoration.underline,
                decorationColor: COLOR.themeSelectedColor,
                decorationThickness: 1,
              ),
            ),
            SizedBox(height: 30.w),
            //确认修改
            InkWell(
              onTap: () => controller.onClick("确认修改"),
              child: AppBgImageButtonView(
                width: 300.w,
                height: 46.w,
                imageBg: AppImagePath.mine_button_bg,
                fit: BoxFit.cover,
                borderRadius: BorderRadius.circular(23.w),
                text: "确认修改",
                textColor: COLOR.white,
                textSize: 16.w,
              ),
            ),
            SizedBox(height: 30.w),
            TextView(
              "开通任意会员每月可获得5次修改机会",
              textSize: 16.w,
              textColor: COLOR.black,
            ),
            Obx(
              () => controller.userService.isVIP
                  ? TextView(
                      "当前剩余修改次数:${controller.userService.user.modifyNum ?? 0}",
                      textSize: 16.w,
                      textColor: COLOR.themeSelectedColor,
                    )
                  : const SizedBox.shrink(),
            ),
            SizedBox(height: 40.w),
          ],
        ),
      ),
    );
  }

  _buildItemInputView() {
    return Container(
      height: 55.w,
      alignment: Alignment.center,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextView(
            "用户名：",
            textSize: 16.w,
            textColor: COLOR.color_333333,
          ),
          Expanded(
            child: Obx(
              () => TextFieldView(
                focusNode: controller.focusNode,
                controller: controller.userNameTextEditingController,
                fontSize: 14.w,
                textColor: COLOR.color_999999,
                isEnabled: controller.isEnabled.value,
                border: InputBorder.none,
                lineHeight: 1.3,
                maxLines: 1,
              ),
            ),
          ),
          SizedBox(width: 18.5.w),
          InkWell(
            onTap: () => controller.onClick("修改用户名"),
            child: TextView(
              "修改",
              textSize: 14.w,
              textColor: COLOR.color_999999,
            ),
          ),
          SizedBox(width: 18.5.w),
          Icon(
            Icons.chevron_right,
            size: 16.w,
            color: COLOR.color_ACACB8,
          ),
        ],
      ),
    );
  }

  _buildItemAdvancedFeatures(MineAdvancedFeaturesModel model) {
    var describe = "".obs;
    describe.value = model.describe ?? "";
    return SizedBox(
      height: 60.w,
      child: InkWell(
        onTap: () => controller.onClick(model.title ?? ""),
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  TextView(
                    model.title ?? "",
                    textSize: 16.w,
                    textColor: COLOR.color_333333,
                  ),
                  Expanded(
                    child: Container(
                      alignment: Alignment.centerRight,
                      child: Obx(
                        () => TextView(
                          model.title == "清除缓存"
                              ? controller.imageCachesize.value
                              : model.title == "检查更新"
                                  ? controller.version.value
                                  : describe.value,
                          textSize: 14.w,
                          textColor: COLOR.color_999999,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 18.5.w),
                  Icon(
                    Icons.chevron_right,
                    size: 16.w,
                    color: COLOR.color_ACACB8,
                  ),
                ],
              ),
            ),
            Divider(
              color: COLOR.color_F0F0F0,
              height: 1.w,
            ),
          ],
        ),
      ),
    );
  }
}
