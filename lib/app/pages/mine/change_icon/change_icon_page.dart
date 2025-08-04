import 'package:chigua_app/app/model/common_image_title_model.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/app_bar/app_bar_view.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'change_icon_page_controller.dart';

class ChangeIconPage extends GetView<ChangeIconPageController> {
  const ChangeIconPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: const AppBarView(
        titleText: "更换桌面图标",
        backgroundColor: COLOR.white,
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(vertical: 20.w, horizontal: 16.w),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 0,
        mainAxisSpacing: 20,
      ),
      itemCount: controller.logoLists.length,
      itemBuilder: (BuildContext context, int index) {
        return InkWell(
          onTap: () => controller.changeIcon(index),
          child: _buildIconView(controller.logoLists[index]),
        );
      },
    );
  }

  _buildIconView(CommonImageTitleModel model) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ImageView(
          model.imagePath ?? "",
          width: 54.w,
          height: 54.w,
        ),
        SizedBox(height: 16.w),
        TextView(
          model.title ?? "",
          textSize: 12.w,
          textColor: COLOR.black,
        ),
      ],
    );
  }
}
