/*
 * @Author: wangdazhuang
 * @Date: 2024-11-02 15:35:57
 * @LastEditTime: 2024-11-04 15:38:27
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/common/views/dialog.dart
 */
import 'package:chigua_app/common/utils/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

///自定义toast
showToast(String message) {
  SmartDialog.showToast(
    message,
    alignment: Alignment.center,
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          color: COLOR.translucent_50,
          borderRadius: BorderRadius.circular(5.w),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Text(
          message,
          style: TextStyle(
            color: COLOR.white,
            fontSize: 16.w,
          ),
        ),
      );
    },
  );
}
