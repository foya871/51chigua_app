/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-07 15:53:28
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-26 19:43:34
 * @FilePath: /51chigua_app/lib/common/components/ad_banner/top_icon_ad.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/common/components/circle_image.dart';

import 'package:chigua_app/common/utils/ad_jump.dart';

import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/color.dart';

class TopIconAd extends StatelessWidget {
  final AdApiType adress;

  const TopIconAd({
    super.key,
    required this.adress,
  });

  @override
  Widget build(BuildContext context) {
    final ads = AdUtils().getAdLoadInOrder(adress);
    return ads.isNotEmpty
        ? Wrap(
            spacing: 12.w,
            runSpacing: 12.w,
            children: ads.map((ad) {
              return SizedBox(
                width: 64.w,
                child: Column(
                  children: [
                    CircleImage(
                      url: ad.adImage,
                    ),
                    Text(
                      '${ad.adName}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: COLOR.hexColor('#333'), fontSize: 14.w),
                    ).marginTop(8.w)
                  ],
                ).onOpaqueTap(() {
                  kAdjump(ad);
                }),
              );
            }).toList(),
          )
        : const SizedBox.shrink();
  }
}
