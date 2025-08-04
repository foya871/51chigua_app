/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-07 15:08:24
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-02 11:03:01
 * @FilePath: /51chigua_app/lib/app/modules/discover/widgets/ad.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:chigua_app/common/components/ad/ad_enum.dart';
import 'package:chigua_app/common/components/ad_banner/insert_ad.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DiscoverAd extends StatelessWidget {
  const DiscoverAd({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.w)),
      child: Stack(
        children: [
          InsertAd(
            adress: AdApiType.TOP_BANNER,
            height: 134.w,
            width: 280.w,
          ),
          Positioned(
              right: 6.w,
              bottom: 6.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                    color: const Color.fromRGBO(0, 0, 0, 0.2),
                    borderRadius: BorderRadius.circular(2.w)),
                child: Text(
                  '广告',
                  style: TextStyle(color: Colors.white, fontSize: 12.w),
                ),
              ))
        ],
      ),
    );
  }
}
