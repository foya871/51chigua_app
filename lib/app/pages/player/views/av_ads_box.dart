import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../common/assets/styles.dart';
import '../../../../common/components/circle_image.dart';
import '../../../../common/utils/ad_jump.dart';
import '../../../../common/utils/color.dart';

class AvAdsBox extends StatelessWidget {
  final VideoPlayController vc;

  const AvAdsBox({super.key, required this.vc});

  @override
  Widget build(BuildContext context) {
    if (vc.ads.isEmpty) {
      return const SizedBox.shrink();
    }
    return Wrap(
      alignment: WrapAlignment.start,
      runSpacing: 10.w,
      spacing: 13.w,
      children: vc.ads.map((e) {
        final w = (Get.width - 52.w - 32.w) / 5.0;
        return SizedBox(
          width: w,
          height: 90.w,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleImage.network(
                e.adImage ?? '',
                size: w,
              ),
              SizedBox(
                width: w,
                height: 20.w,
                child: Text(
                  e.adName ?? '',
                  overflow: TextOverflow.ellipsis,
                  style: kTextStyle(
                    COLOR.color_333333,
                    fontsize: 14.w,
                  ),
                ),
              ),
            ],
          ),
        ).onOpaqueTap(() {
          final url = e.adJump ?? '';
          if (url.isEmpty) {
            return;
          }
          kAdjump(e);
        });
      }).toList(),
    ).marginVertical(15.w);
  }
}
