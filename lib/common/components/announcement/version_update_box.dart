/*
 * @Author: wdz
 * @Date: 2025-05-07 20:41:06
 * @LastEditTime: 2025-06-19 11:07:36
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /51chigua_app/lib/common/components/announcement/version_update_box.dart
 */
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../app/model/advertisements/app_update.dart';
import '../../../generate/app_image_path.dart';
import '../../assets/styles.dart';
import '../../utils/ad_jump.dart';
import '../../utils/color.dart';
import '../../utils/context_link.dart';
import '../easy_button.dart';
import '../text_view.dart';

class VersionUpdateBox extends StatelessWidget {
  final AppUpdateModel model;
  final VoidCallback? dismiss;
  const VersionUpdateBox({super.key, required this.model, this.dismiss});
  @override
  Widget build(BuildContext context) {
    final itemW = model.isForceUpdate == true ? 252.w : 120.w;
    final itemH = 40.w;
    return Container(
      width: 300.w,
      height: 450.w,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImagePath.up_bg), fit: BoxFit.fill)),
      child: Column(
        children: [
          160.verticalSpaceFromWidth,
          TextView("版本升级",
              textColor: const Color(0xff040404),
              fontWeight: FontWeight.bold,
              textSize: 18.w),
          15.verticalSpaceFromWidth,
          Expanded(
              child: SingleChildScrollView(
            child: Text.rich(
                    TextSpan(
                        children: contextLink(
                            model.info ?? '',
                            TextStyle(
                                color: COLOR.themeSelectedColor,
                                fontSize: 14.w))),
                    style: TextStyle(color: COLOR.black, fontSize: 12.w))
                .padding(EdgeInsets.symmetric(horizontal: 16.w)),
          )),
          15.verticalSpaceFromWidth,
          SizedBox(
            width: 252.w,
            height: 40.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (model.isForceUpdate == true)
                  EasyButton('立即更新',
                      width: itemW,
                      height: itemH,
                      borderRadius: BorderRadius.circular(20.w),
                      backgroundColor: COLOR.themeSelectedColor,
                      textStyle: kTextStyle(Colors.white,
                          fontsize: 15.w, weight: FontWeight.bold),
                      onTap: () => jumpExternalAddress(model.link ?? '', null)),
                if (model.isForceUpdate == false)
                  EasyButton('暂不更新',
                      width: itemW,
                      height: itemH,
                      borderRadius: BorderRadius.circular(20.w),
                      backgroundColor: const Color(0xffacacac),
                      textStyle: kTextStyle(Colors.white,
                          fontsize: 15.w, weight: FontWeight.bold),
                      onTap: () => dismiss?.call()),
                if (model.isForceUpdate == false)
                  EasyButton('立即更新',
                      width: itemW,
                      height: itemH,
                      borderRadius: BorderRadius.circular(20.w),
                      backgroundColor: COLOR.themeSelectedColor,
                      textStyle: kTextStyle(Colors.white,
                          fontsize: 15.w, weight: FontWeight.bold),
                      onTap: () => jumpExternalAddress(model.link ?? '', null)),
              ],
            ),
          ),
          15.verticalSpaceFromWidth,
        ],
      ),
    );
  }
}
