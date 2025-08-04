/*
 * @Author: wangdazhuang
 * @Date: 2024-12-03 09:12:34
 * @LastEditTime: 2025-07-28 23:13:25
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/views/start_ad.dart
 */

import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/assets/styles.dart';
import '../../../../common/components/ad/ad.dart';
import '../../../../common/components/easy_button.dart';
import '../../../../common/components/image_view.dart';
import '../../../../common/utils/ad_jump.dart';

class StartAd extends StatelessWidget {
  final VideoPlayController vc;
  const StartAd({super.key, required this.vc});

  AdInfoModel get _ad => vc.startAd;

  void _tapAd() {
    jumpExternalURL(_ad.adJump);
  }

  @override
  Widget build(BuildContext context) {
    if (!vc.showStartAd.value) return const SizedBox.shrink();
    final count = vc.startTimerAdCount;
    final txt = "${count}s";
    return Positioned.fill(
      child: Stack(
        children: [
          Positioned.fill(
            child: ImageView(_ad.adImage).onTap(() => _tapAd()),
          ),
          Positioned(
            right: 14.w,
            bottom: 20.w,
            child: EasyButton(
              txt,
              backgroundColor: Colors.black.withValues(alpha: 0.8),
              textStyle: kTextStyle(Colors.white, fontsize: 14.w),
              height: 30.w,
              borderRadius: BorderRadius.circular(15.w),
            ),
          )
        ],
      ),
    );
  }
}
