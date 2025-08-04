/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-22 20:53:07
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-02 11:44:43
 * @FilePath: /51chigua_app/lib/app/pages/home/remain_times.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/circle_image.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RemainTimes extends StatelessWidget {
  const RemainTimes({super.key});

  @override
  Widget build(BuildContext context) {
    final userService = Get.find<UserService>();
    return userService.isVIP
        ? const SizedBox.shrink()
        : Container(
            height: 84.w,
            margin: EdgeInsets.only(top: 15.w),
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(AppImagePath.home_tip_bg))),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(padding: EdgeInsets.only(left: 10.w)),
                Obx(() =>
                    CircleImage.network(userService.user.logo, size: 58.w)),
                SizedBox(width: 10.w),
                Text('您今日剩余免费吃瓜次数：',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                        fontSize: Styles.fontSize.sm,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xfff77c80))),
                Obx(() {
                  final freeCount = userService.freeGossipWatches;
                  return Expanded(
                    child: Text(
                      '$freeCount',
                      style: TextStyle(
                        fontSize: Styles.fontSize.m,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xfff77c80),
                      ),
                    ),
                  );
                }),
                Image.asset(AppImagePath.shi_pin_open_vip,
                        width: 117.w, height: 30.w)
                    .onTap(() => Get.toMembershipCenter(tabIndex: 0)),
                Padding(padding: EdgeInsets.only(right: 10.w))
              ],
            ),
          );
  }
}
