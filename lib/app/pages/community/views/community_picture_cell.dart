import 'package:chigua_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/app/model/community/community_model.dart';
import 'package:chigua_app/app/model/community/community_video_model.dart';
import 'package:chigua_app/common/utils/extension.dart';

class CommunityPictureCell extends StatelessWidget {
  final CommunityModel data;
  final int width;
  final int height;
  final BorderRadius? borderRadius;
  final bool? oneDisplay;
  late CommunityVideoModel videoBean = CommunityVideoModel.fromJson({});
  late List<String> images = [];
  late int totalNum = 0;
  late int lastNum = 0;
  late bool hasVideo = false;

  CommunityPictureCell({
    super.key,
    required this.data,
    required this.width,
    required this.height,
    this.borderRadius,
    this.oneDisplay,
  });

  void setPicture() {
    if (data.contents != null) {
      for (int i = 0; i < data.contents!.length; i++) {
        switch (data.contents![i].type) {
          case 1:
            if (data.contents![i].images != null) {
              var urls = data.contents![i].images;
              for (int i = 0; i < urls!.length; i++) {
                images.add(urls[i] ?? '');
              }
            }
            break;

          case 2:
            videoBean = data.contents![i].video!;
            images.insert(0, videoBean.coverImg ?? '');
            break;
        }
      }
      totalNum = images.length;
    }

    if (images.length > 3) {
      images = images.sublist(0, 3);
      lastNum = totalNum - 3;
    }
  }

  @override
  Widget build(BuildContext context) {
    setPicture();
    return images.isNotEmpty
        ? images.length == 1 && oneDisplay == true
            ? Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  ImageView(
                    images[0] ?? '',
                    width: double.infinity,
                    height: 164.w,
                    borderRadius: borderRadius ?? BorderRadius.zero,
                  ),
                  Visibility(
                    maintainSize: false,
                    maintainAnimation: true,
                    maintainState: true,
                    maintainInteractivity: false,
                    visible: hasVideo,
                    child: Center(
                      child: Image.asset(
                        AppImagePath.community_video_play,
                        width: 30.w,
                        height: 30.w,
                      ),
                    ),
                  ),
                ],
              )
            : Wrap(
                    spacing: 10.w,
                    runSpacing: 10.w,
                    children: images.asMap().entries.map((e) {
                      return e.key == 0
                          ? Stack(
                              children: <Widget>[
                                ImageView(
                                  e.value,
                                  width: width.w,
                                  height: width.w,
                                  borderRadius:
                                      borderRadius ?? BorderRadius.zero,
                                ),
                                Positioned(
                                  top: 0,
                                  left: 0,
                                  bottom: 0,
                                  right: 0,
                                  child: Visibility(
                                    maintainSize: false,
                                    maintainAnimation: true,
                                    maintainState: true,
                                    maintainInteractivity: false,
                                    visible: hasVideo,
                                    child: Center(
                                      child: Image.asset(
                                        AppImagePath.community_video_play,
                                        width: 30.w,
                                        height: 30.w,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : ImageView(
                              e.value,
                              width: width.w,
                              height: width.w,
                              borderRadius: borderRadius ?? BorderRadius.zero,
                            );
                    }).toList())
                .paddingBottom(10.w)
        : const SizedBox.shrink();
  }
}
