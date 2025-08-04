/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 09:06:25
 * @LastEditTime: 2024-12-03 17:01:41
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/views/av_pause_ad.dart
 */
import 'package:chigua_app/common/components/ad/ad_info_model.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import '../controllers/video_play_controller.dart';

class AvPauseAd extends StatelessWidget {
  final VideoPlayController vc;
  const AvPauseAd({super.key, required this.vc});

  _tapAd() {
    final ad = vc.pauseAd.value;
    if (ad.adId == AdInfoModel.fromJson({}).adId) return;
    kAdjump(ad);
  }

  @override
  Widget build(BuildContext context) {
    Size adSize = const Size(300, 170);
    Size xSize = const Size(25, 25);
    Size size = Size(adSize.width + xSize.width + 5, adSize.height);
    if (vc.isPauseAdEmpty) return const SizedBox.shrink();
    return Positioned.fill(
      child: Visibility(
        visible: vc.showPauseAd.value,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.black.withOpacity(0.2),
          alignment: Alignment.center,
          child: SizedBox(
            width: size.width,
            height: size.height,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: adSize.width,
                  height: adSize.height,
                  child: ImageView(vc.pauseAd.value.adImage ?? ''),
                ).onTap(_tapAd),
                Image.asset(
                  AppImagePath.player_cancel_btn,
                  width: xSize.width,
                  height: xSize.height,
                ).onTap(() {
                  vc.showPauseAd.value = false;
                  vc.update();
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
