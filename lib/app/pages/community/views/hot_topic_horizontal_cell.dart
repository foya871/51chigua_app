import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/app/model/community/community_topic_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HotTopicHorizontalCell extends StatelessWidget {
  final CommunityTopicModel data;

  const HotTopicHorizontalCell({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        ImageView(
          data.logo ?? '',
          width: 58.w,
          height: 58.w,
          borderRadius: Styles.borderRaidus.m,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '#${data.name}',
              style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500),
            ).marginOnly(top: 5.h),
            Text(
              '${Utils.numFmtCh(data.postNum ?? 0)}动态',
              style: TextStyle(
                  color: COLOR.color_959595,
                  fontSize: 12.w,
                  fontWeight: FontWeight.w400),
            ).marginOnly(top: 8.h),
          ],
        ).marginOnly(left: 6.w),
      ],
    ).marginOnly(right: 10.w).onOpaqueTap(() {
      Get.toTopicDetail(
        name: data.name ?? '',
        topicId: data.id ?? '',
      );
    });
  }
}
