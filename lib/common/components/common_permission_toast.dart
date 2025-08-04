/*
 * @Author: wangdazhuang
 * @Date: 2024-08-20 20:40:14
 * @LastEditTime: 2024-12-03 16:43:06
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/common/components/common_permission_toast.dart
 */
import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:get/get.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// context 上下文
/// title 标题
/// desc 描述
/// okAction 点击确定按钮的事件回掉
///
// ignore: non_constant_identifier_names
void permissionToast(BuildContext context,
    {String? title,
    String? desc,
    String? oktitle,
    String? info,
    VoidCallback? okAction}) {
  if (Get.isDialogOpen == true) return;
  Get.dialog(
    Dialog(
      child: Container(
        width: 300.w,
        height: 212.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 55.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  border: Border(
                      bottom: BorderSide(color: COLOR.hexColor('#F0F0F0')))),
              child: Text(
                title ?? "温馨提示",
                style: TextStyle(
                    color: COLOR.hexColor("#333"),
                    fontWeight: FontWeight.bold,
                    fontSize: 16.w),
              ),
            ),
            SizedBox(height: 20.w),
            Text(
              desc ?? "本视频需要开通浅网会员",
              style: TextStyle(
                  color: COLOR.hexColor("#333"),
                  fontWeight: FontWeight.bold,
                  fontSize: 16.w),
            ),
            SizedBox(height: 10.w),
            Text(info ?? "升级至尊会员享受全站无限观影特权",
                style:
                    TextStyle(color: COLOR.hexColor("#333"), fontSize: 16.w)),
            SizedBox(height: 25.w),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  alignment: Alignment.center,
                  width: 112.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    color: COLOR.hexColor("#eee"),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "稍后再说",
                    style: TextStyle(
                        color: COLOR.hexColor("#666"),
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500),
                  ),
                ).onTap(() => Get.back()),
                Container(
                  alignment: Alignment.center,
                  width: 112.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          COLOR.hexColor('#F78248'),
                          COLOR.hexColor('#F52C0F'),
                          COLOR.hexColor('#F5019A')
                        ]),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    oktitle ?? "充值会员",
                    style: TextStyle(
                        color: COLOR.hexColor("#fff"),
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500),
                  ),
                ).onTap(() {
                  Get.back();
                  //自定义事件
                  if (okAction != null) {
                    okAction();
                  } else {
                    Get.toMembershipCenterVip();
                  }
                }),
              ],
            ).paddingHorizontal(28.w),
          ],
        ),
      ),
    ),
  );
}
