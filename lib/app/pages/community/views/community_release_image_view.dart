import 'package:chigua_app/app/model/community/community_release_content_model.dart';
import 'package:chigua_app/app/pages/community/controllers/community_release_page_controller.dart';
import 'package:chigua_app/common/components/image_upload/image_upload.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

class CommunityReleaseImageView extends StatelessWidget {
  const CommunityReleaseImageView(
      {super.key, required this.controller, required this.model});

  final CommunityReleasePageController controller;
  final CommunityReleaseContentModel model;

  void success(List<String> images) {
    controller.addImages(model, images);
  }

  @override
  Widget build(BuildContext context) {
    return ImageUpload(
      success: (v) {
        success(v);
      },
    ).marginOnly(top: 24.w);
  }
}
