/*
 * @Author: wangdazhuang
 * @Date: 2024-11-23 11:39:54
 * @LastEditTime: 2024-12-05 19:23:28
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/community/views/community_info_cell.dart
 */
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/image_viewer/image_viewer_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/env/environment_service.dart';
import 'package:chigua_app/app/model/community/community_info_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/extension.dart';

class CommunityInfoCell extends StatelessWidget {
  const CommunityInfoCell({
    super.key,
    required this.data,
    required this.pictures,
  });

  final CommunityInfoModel data;
  final List<String> pictures;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: data.dataType == 0
          ? Text(
              data.text ?? '',
              style: TextStyle(
                color: COLOR.color_333333,
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
            ).marginOnly(bottom: 10.w)
          : data.dataType == 1
              ? ImageView(
                  data.image ?? '',
                  clipWidth: 1,
                ).marginOnly(bottom: 10.w).onOpaqueTap(() {
                  imageViewerSheet(data.image ?? '', pictures);
                })
              : Stack(
                  alignment: Alignment.center,
                  children: <Widget>[
                    ImageView(
                      data.video?.coverImg ?? '',
                      width: MediaQuery.of(context).size.width,
                      height: 186.w,
                    ),
                    Image.asset(
                      AppImagePath.community_video_play,
                      width: 39.w,
                      height: 39.w,
                    ),
                  ],
                ).marginOnly(bottom: 10.w).onOpaqueTap(() {
                  if (data.video == null) return;
                  final ww = data.video!.width ?? 0;
                  final w = ww == 0 ? Get.width : ww;

                  final hh = data.video!.height ?? 0;
                  final h = hh == 0 ? Get.height : hh;
                  final asp = w / h;
                  final playPath = Environment.buildAuthPlayUrlString(
                      videoUrl: data.video?.videoUrl,
                      authKey: data.video?.authKey,
                      id: data.video?.cdnRes?.id);
                  Get.toComonVideoPlay(url: playPath, asp: asp);
                }),
    );
  }
}
