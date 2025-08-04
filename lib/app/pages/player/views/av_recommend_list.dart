/*
 * @Author: wangdazhuang
 * @Date: 2024-11-05 20:13:20
 * @LastEditTime: 2024-11-08 17:35:32
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/views/av_recommend_list.dart
 */
import 'package:chigua_app/app/model/video_base_model.dart';
import 'package:chigua_app/app/pages/player/controllers/av_recommend_controller.dart';
import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/no_more/no_data_masonry_grid_view.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';

import '../../../../common/utils/utils.dart';

class AvRecommendList extends GetView<AvRecommendController> {
  final VideoPlayController vc;
  const AvRecommendList({super.key, required this.vc});

  Widget _recommendCell(VideoBaseModel item) {
    final duration = Utils.secondsToTime(item.playTime ?? 0);
    final num = "${Utils.numFmtCh(item.fakeWatchNum ?? 0)}人看过";
    final style = kTextStyle(COLOR.hexColor("#343636"), fontsize: 10.w);
    final cellW = 180.w;
    return SizedBox(
      width: cellW,
      child: Column(
        children: [
          SizedBox(
            width: cellW,
            height: 102.w,
            child: ImageView(item.hCover),
          ),
          SizedBox(
            width: cellW,
            child: Text(
              item.title ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.left,
              style: kTextStyle(
                COLOR.color_333333,
                fontsize: 12.w,
                weight: FontWeight.w600,
              ),
            ).marginOnly(top: 3.w),
          ),
          SizedBox(
            width: cellW,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  num,
                  textAlign: TextAlign.left,
                  style: style,
                ),
                Text(
                  duration,
                  textAlign: TextAlign.left,
                  style: style,
                ),
              ],
            ),
          ).marginOnly(top: 5.w)
        ],
      ),
    );
  }

  @override
  Widget build(Object context) {
    return BaseRefreshWidget(
      controller,
      enableLoad: false,
      child: GetBuilder<AvRecommendController>(
        builder: (_) {
          return NoDataMasonryGridView.builder(
            gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 8.w,
            itemCount: _.items.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final item = _.items[index];
              return _recommendCell(item).onOpaqueTap(
                  () => vc.fetchVideoDetailByVideoId(item.videoId!));
            },
          ).marginHorizontal(16.w);
        },
      ),
    );
  }
}
