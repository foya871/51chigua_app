/*
 * @Author: wangdazhuang
 * @Date: 2024-11-06 16:17:23
 * @LastEditTime: 2024-11-06 16:54:25
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/views/av_change_speed.dart
 */
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

import '../../../../common/utils/color.dart';

class AvChangeSpeed extends StatelessWidget {
  final double current;
  final void Function(double)? tap;
  const AvChangeSpeed({super.key, required this.current, this.tap});

  _tap({required double v}) {
    if (tap == null) {
      return;
    }
    tap!(v);
  }

  @override
  Widget build(BuildContext context) {
    final items = [0.5, 1.0, 1.25, 1.5, 2.0];
    return Container(
      width: double.infinity,
      height: 300.w,
      decoration: BoxDecoration(
          color: COLOR.white, borderRadius: BorderRadius.circular(12)),
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final v = items[index];
          return Container(
            width: double.infinity,
            height: 50.w,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: COLOR.hexColor('#F0F0F0'),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Visibility(
                  visible: v == current,
                  child: Icon(
                    Icons.check_sharp,
                    size: 22.w,
                  ).marginOnly(right: 5.w),
                ),
                Text(
                  '$v',
                  style: kTextStyle(COLOR.color_666666, fontsize: 16.w),
                )
              ],
            ),
          ).onTap(() => _tap(v: v));
        },
      ),
    );
  }
}
