import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/community/community_model.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:get/get.dart';

class CommunityBottomCell extends StatefulWidget {
  final CommunityModel data;

  const CommunityBottomCell({super.key, required this.data});

  @override
  State createState() => _CommunityBottomCellState();
}

class _CommunityBottomCellState extends State<CommunityBottomCell> {
  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    if (result) {
      setState(() {
        if (isLike == true) {
          widget.data.fakeLikes = (widget.data.fakeLikes! - 1);
        } else {
          widget.data.fakeLikes = (widget.data.fakeLikes! + 1);
        }
        widget.data.isLike = !isLike;
      });
    }
  }

  Future communityFavorite(int dynamicId, bool isFavorite) async {
    final resp = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: isFavorite,
    );
    if (resp) {
      setState(() {
        if (isFavorite == true) {
          widget.data.realFavorites = (widget.data.realFavorites! - 1);
        } else {
          widget.data.realFavorites = (widget.data.realFavorites! + 1);
        }
        widget.data.isFavorite = !isFavorite;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            Row(
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_watch,
                  width: 18.w,
                  height: 15.w,
                ),
                Text(
                  '${widget.data.fakeWatchTimes ?? 0}',
                  style: TextStyle(
                    color: COLOR.color_959595,
                    fontSize: 12.w,
                  ),
                ).marginOnly(left: 5.w),
              ],
            ),
            Row(
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_comment,
                  width: 15.w,
                  height: 15.w,
                ),
                Text(
                  '${widget.data.commentNum ?? 0}',
                  style: TextStyle(
                    color: COLOR.color_959595,
                    fontSize: 12.w,
                  ),
                ).marginOnly(left: 5.w),
              ],
            ).marginOnly(left: 30.w),
            Row(
              children: <Widget>[
                Image.asset(
                  widget.data.isLike == true
                      ? AppImagePath.community_praise_selected
                      : AppImagePath.community_praise_unselected,
                  width: 17.w,
                  height: 16.w,
                ),
                Text(
                  '${widget.data.fakeLikes ?? 0}',
                  style: TextStyle(
                      color: COLOR.color_959595,
                      fontSize: 12.w,
                      fontWeight: FontWeight.w400),
                ).marginOnly(left: 5.w),
              ],
            ).marginOnly(left: 30.w).onOpaqueTap(() {
              communityPraise(widget.data.dynamicId ?? 0, widget.data.isLike!);
            }),
          ],
        ),
        widget.data.topic != null
            ? TextView(
                '#${widget.data.topic?.name}',
                textColor: COLOR.color_ff0331,
                textSize: 12.w,
              ).onOpaqueTap(() {
                Get.toTopicDetail(
                  name: widget.data.topic?.name ?? '',
                  topicId: widget.data.topic?.id ?? '',
                );
              })
            : const SizedBox.shrink(),
      ],
    );
  }
}
