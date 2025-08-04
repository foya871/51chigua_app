/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 11:08:30
 * @LastEditTime: 2024-11-20 20:30:42
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/views/av_discount_ad.dart
 */
import 'package:chigua_app/app/model/play/time_discount_model.dart';
import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/countdown/two_row_countdown.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/components/image_view.dart';

class AvDiscountAd extends StatelessWidget {
  final VideoPlayController vc;

  const AvDiscountAd({super.key, required this.vc});
  @override
  Widget build(BuildContext context) {
    final discount = vc.discount.value;
    if (discount.actUrl == TimeDiscountModel.fromJson({}).actUrl) {
      return const SizedBox.shrink();
    }
    return Center(
      child: SizedBox(
        width: 368.w,
        height: 64.w,
        child: Stack(
          children: [
            Positioned.fill(
              child: ImageView(
                discount.coverPicture ?? '',
                fit: BoxFit.fill,
                borderRadius: BorderRadius.circular(32.w),
              ),
            ),
            Positioned(
              left: 30.w,
              top: 10.w,
              child: TwoRowCountdown(
                textStyle: kTextStyle(COLOR.white,
                    fontsize: 12.w, weight: FontWeight.bold),
                digitSepratorWidth: 4.w,
                digitBgHeight: 30.w,
                digitBgWidth: 30.w,
                digitStyle: kTextStyle(COLOR.white,
                    fontsize: 14.w, weight: FontWeight.bold),
                digitBgColor: COLOR.hexColor("#f26e23"),
                duration: Duration(milliseconds: discount.countDown ?? 0),
                key: UniqueKey(),
              ),
            )
          ],
        ),
      ).onTap(() {
        jumpExternalURL(discount.actUrl ?? '');
      }),
    );
  }
}
