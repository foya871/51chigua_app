import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../common/assets/styles.dart';
import '../../../../common/utils/enum.dart';
import '../../../../common/utils/utils.dart';
import '../../../routes/routes.dart';
import '../../../../common/utils/color.dart';
import 'video_progress_download_button.dart';

class AvBtnsBox extends StatelessWidget {
  final VideoPlayController vc;
  const AvBtnsBox({super.key, required this.vc});

  _buildOneBtn({
    required String title,
    required String assname,
    VoidCallback? tap,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          assname,
          width: 28.w,
          height: 28.w,
        ),
        SizedBox(height: 3.w),
        Text(title,
            style: kTextStyle(COLOR.hexColor("#343636"), fontsize: 12.w))
      ],
    ).onTap(() {
      if (tap != null) {
        tap();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isPayVideo = vc.video.value.videoType == VideoTypeValueEnum.Pay;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildOneBtn(
          title: Utils.numFmt(vc.video.value.fakeLikes ?? 0),
          assname: (vc.video.value.like ?? false)
              ? AppImagePath.player_like_y
              : AppImagePath.player_like,
          tap: () {
            vc.likeAction();
          },
        ),
        _buildOneBtn(
          title: (vc.video.value.favorite ?? false) ? "已收藏" : "收藏",
          assname: (vc.video.value.favorite ?? false)
              ? AppImagePath.player_collect_y
              : AppImagePath.player_collect,
          tap: () {
            vc.collectAction();
          },
        ),
        _buildOneBtn(
          title: isPayVideo ? '付费视频' : 'VIP视频',
          assname: isPayVideo
              ? AppImagePath.player_video_pay
              : AppImagePath.player_video_vip,
          tap: () {},
        ),
        VideoProgressDownloadButton(detail: vc.video.value, vc: vc),
        _buildOneBtn(
          title: "分享",
          assname: AppImagePath.player_share,
          tap: () {
            Get.toNamed(Routes.mine_earn_by_sharing);
          },
        ),
      ],
    ).marginOnly(top: 15.w).marginHorizontal(20.w);
  }
}
