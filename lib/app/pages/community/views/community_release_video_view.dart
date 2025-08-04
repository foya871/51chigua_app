import 'package:chigua_app/app/pages/community/controllers/community_release_page_controller.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/video_upload/video_upload.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityReleaseVideoView extends StatelessWidget {
  const CommunityReleaseVideoView({
    super.key,
    required this.controller,
  });

  final CommunityReleasePageController controller;

  void success(Map map) {
    controller.addVideo(map);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Expanded(
          child: VideoUpload(
            success: (v) {
              success(v);
            },
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Stack(
            children: <Widget>[
              Image.asset(
                AppImagePath.img_add_album_video_cover,
                width: (MediaQuery.of(context).size.width - 40.w) / 2,
                height: 118.w,
              ),
              Obx(() {
                return controller.cover.value.isNotEmpty
                    ? ImageView(
                        controller.cover.value,
                        width: (MediaQuery.of(context).size.width - 40.w) / 2,
                        height: 118.w,
                      )
                    : const SizedBox.shrink();
              }),
            ],
          ).onOpaqueTap(() {
            if (kIsWeb) {
              controller.pickImage(3);
              return;
            }
            controller.pickImage(1);
          }),
        ),
      ],
    ).marginOnly(top: 24.w);
  }
}
