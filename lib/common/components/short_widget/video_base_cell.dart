import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/popups/buy_gold_bottom_sheet.dart';
import 'package:chigua_app/common/popups/buy_vip_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../app/model/axis_cover.dart';
import '../../../app/model/video_base_model.dart';
import '../../../app/routes/routes.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import '../../assets/styles.dart';
import '../../utils/consts.dart';
import '../../utils/enum.dart';
import '../../utils/extension.dart';
import '../../utils/utils.dart';
import '../image_view.dart';
import 'video_duration_cell.dart';
import 'video_type_banner.dart';

class VideoBaseCell extends StatelessWidget {
  static final smallWidth = 180.w;
  static final smallImageHeight = 105.w;
  static const bigWidth = double.infinity;
  static final bigImageHeight = 189.w;

  final VideoBaseModel video;
  final double? titleFontSize;
  final double? titleHeight;
  final BorderRadius? borderRadius;
  final double imageHeight;
  final double? width;
  final CoverImgAxis coverAxis;
  final double shadowRowHeight;
  final bool showPlayButton;

  VideoBaseCell.small(this.video, {super.key})
      : titleFontSize = Styles.fontSize.s,
        titleHeight = 34.w,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = smallImageHeight,
        width = smallWidth,
        coverAxis = CoverImgAxis.horizontal,
        shadowRowHeight = 15.w,
        showPlayButton = false;

  VideoBaseCell.big(this.video, {super.key})
      : titleFontSize = Styles.fontSize.s,
        titleHeight = 34.w,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = bigImageHeight,
        width = bigWidth,
        coverAxis = CoverImgAxis.horizontal,
        shadowRowHeight = 33.w,
        showPlayButton = true;

  Widget _buildVideoType() => VideoTypeBanner(
        videoType: video.videoType!,
        price: video.price,
      );

  Widget _buildDuration() => VideoDurationCell(playTime: video.playTime);

  Widget _buildCover() => ImageView(
        video.coverByAxis(coverAxis),
        width: double.infinity,
        height: imageHeight,
        fit: BoxFit.cover,
        borderRadius: borderRadius,
        axis: coverAxis,
      );

  Widget _buildTitle() {
    return SizedBox(
      width: width,
      child: Text(
        video.title ?? '',
        maxLines: 1,
        style: TextStyle(
          fontSize: 14.w,
          overflow: TextOverflow.ellipsis,
          fontWeight: FontWeight.w500,
          color: COLOR.color_333333,
        ).copyWith(fontSize: titleFontSize),
      ),
    );
  }

  Widget _buildPlayButton() {
    return Image.asset(
      AppImagePath.icons_play_white,
      width: 44.w,
      height: 44.w,
    );
  }

  Widget _buildShadowRow() {
    return Container(
      // width: width,
      height: shadowRowHeight,
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      decoration: BoxDecoration(image: Styles.gradient.gradientImage),
      alignment: Alignment.centerRight,
      child: _buildDuration(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> stack = [];
    stack.add(_buildCover());
    if (showPlayButton) {
      stack.add(Positioned.fill(child: Center(child: _buildPlayButton())));
    }
    // final topLeft = _buildVideoType();
    // stack.add(Positioned(left: 3.w, top: 3.w, child: topLeft));
    stack.add(Positioned.fill(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: _buildShadowRow(),
      ),
    ));

    return Container(
      width: width,
      decoration: BoxDecoration(borderRadius: borderRadius),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(children: stack)
              .onTap(() => Get.toPlayVideo(videoId: video.videoId!)),
          8.verticalSpace,
          _buildTitle(),
        ],
      ),
    );
  }
}
