import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../app/model/station_model.dart';
import '../../utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import '../../assets/styles.dart';
import '../../utils/extension.dart';
import 'video_base_cell.dart';
import 'package:chigua_app/app/routes/routes.dart';

class StationBaseCell extends StatelessWidget {
  final StationModel station;

  Widget _buildNameRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 22.w,
              width: 4.w,
              decoration: BoxDecoration(
                color: COLOR.color_ff0331,
                borderRadius: Styles.borderRadius.all(4.w),
              ),
            ),
            6.horizontalSpace,
            Text(
              station.stationName,
              style: TextStyle(
                color: COLOR.color_333333,
                fontSize: 18.w,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Text(
              '更多',
              style: TextStyle(color: COLOR.color_666666, fontSize: 14.w),
            ),
            5.horizontalSpace,
            Image.asset(
              AppImagePath.icons_ic_arrow_right,
              width: 9.w,
              height: 16.w,
            )
          ],
        )
      ],
    ).onOpaqueTap(() => Get.toStationDetail(station));
  }

  Widget _buildVideos() {
    final videos = [...station.videoList];
    List<Widget> children = [];
    if (station.showNum % 2 == 1) {
      final head = videos.removeAt(0);
      children.add(VideoBaseCell.big(head));
    }
    final rows = videos
        .slices(2)
        .map(
          (e) => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: e.map((v) => VideoBaseCell.small(v)).toList(),
          ),
        )
        .toList();
    children.addAll(rows);
    return Column(children: children.joinHeight(12.w));
  }

  const StationBaseCell(this.station, {super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildNameRow(),
        6.verticalSpace,
        _buildVideos(),
      ],
    );
  }
}
