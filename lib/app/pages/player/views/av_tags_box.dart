import 'package:chigua_app/app/model/video_tag_model.dart';
import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../common/utils/color.dart';
import '../../discover/video_tag_detail.dart';

class AvTagsBox extends StatelessWidget {
  final VideoPlayController vc;
  const AvTagsBox({super.key, required this.vc});

  ///跳转标签详情
  _jump2TagVideos(VideoTagModel tag) {
    Navigator.push(
        Get.context!,
        MaterialPageRoute(
            builder: (context) => DiscoverVideoTagDetail(tagsId: tag.tagsId)));
  }

  @override
  Widget build(BuildContext context) {
    final tags = vc.video.value.tags ?? [];
    if (tags.isEmpty) {
      return const SizedBox.shrink();
    }
    final children = tags
        .map((e) => Text("#${e.tagsTitle}",
                style: kTextStyle(COLOR.hexColor("#ff0331"), fontsize: 12))
            .onTap(() => _jump2TagVideos(e)))
        .toList();
    return Wrap(spacing: 12.w, runSpacing: 12.w, children: children);
  }
}
