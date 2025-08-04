/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 09:47:30
 * @LastEditTime: 2024-11-15 09:48:31
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/views/av_permission_box.dart
 */
import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../common/assets/styles.dart';
import '../../../../common/utils/enum.dart';
import '../../../../common/utils/color.dart';

class AvPermissionBox extends StatelessWidget {
  final VideoPlayController vc;
  const AvPermissionBox({super.key, required this.vc});

  BoxDecoration _decorationImg(String imgsrc) {
    return BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              imgsrc,
            ),
            repeat: ImageRepeat.noRepeat,
            fit: BoxFit.fill));
  }

  @override
  Widget build(Object context) {
    final _ = vc;
    if (_.video.value.canWatch == true) {
      return const SizedBox.shrink();
    }
    final type = _.video.value.reasonType ?? VideoReasonTypeValueEnum.VIP;
    final isPay = type == VideoReasonTypeValueEnum.NeedPay;
    final txt = isPay ? '预览视频,高请完整版请购买后观看' : '预览视频,高请完整版请开通会员观看完整版';
    final openTxt = isPay ? '${_.video.value.priceText}金币购买' : '开通会员';
    return SizedBox(
      width: double.infinity,
      height: VideoPlayController.permissionH,
      child: Row(
        children: [
          Container(
            height: double.infinity,
            width: 286.w,
            decoration: _decorationImg(AppImagePath.player_desc_bg),
            alignment: Alignment.center,
            child: Text(
              txt,
              style: kTextStyle(COLOR.white, fontsize: 12.w),
            ),
          ),
          Expanded(
              child: Container(
            height: double.infinity,
            decoration: _decorationImg(AppImagePath.player_open_vip_bg),
            alignment: Alignment.center,
            child: Text(
              openTxt,
              style: kTextStyle(COLOR.black,
                  fontsize: 12.w, weight: FontWeight.w600),
            ),
          ))
        ],
      ),
    ).onOpaqueTap(_.permissionAction);
  }
}
