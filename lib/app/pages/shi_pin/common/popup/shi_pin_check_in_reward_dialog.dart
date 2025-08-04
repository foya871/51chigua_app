import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../common/assets/styles.dart';
import '../../../../../common/components/easy_button.dart';
import '../../../../../common/components/popup/dialog/abstract_dialog.dart';

class ShiPinCheckInRewardDialog extends AbstractDialog {
  final String name;
  ShiPinCheckInRewardDialog(this.name)
      : super(
          barrierColor: Colors.black.withOpacity(0.5),
          borderRadius: Styles.borderRadius.m,
        );
  @override
  Widget build() {
    return Container(
      height: 228.w,
      width: 310.w,
      decoration: BoxDecoration(
        gradient: Styles.gradient.meiRiFuLiBg,
        borderRadius: Styles.borderRadius.m,
      ),
      padding: EdgeInsets.only(
        top: 46.w,
        bottom: 26.w,
        left: 21.w,
        right: 21.w,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '恭喜您获得',
            style: TextStyle(
              fontSize: Styles.fontSize.lm,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            name,
            style: TextStyle(
              color: const Color(0xff844501),
              fontSize: Styles.fontSize.l30,
              fontWeight: FontWeight.bold,
            ),
          ),
          EasyButton(
            '开心收下',
            width: 268.w,
            height: 47.w,
            textStyle: TextStyle(
              color: Styles.color.whiteText,
              fontSize: Styles.fontSize.lm,
              fontWeight: FontWeight.bold,
            ),
            borderRadius: Styles.borderRadius.xl,
            backgroundGradient: Styles.gradient.aiPrimary,
            onTap: () => Get.back(),
          )
        ],
      ),
    );
  }
}
