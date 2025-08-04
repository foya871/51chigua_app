import 'package:chigua_app/app/pages/community/views/community_bottom_cell.dart';
import 'package:chigua_app/app/pages/community/views/community_picture_cell.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:chigua_app/app/model/community/community_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';

class CommunityPersonCell extends StatelessWidget {
  final CommunityModel data;

  const CommunityPersonCell({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              Utils.dateFmt(
                  data.checkAt ?? "", ['yyyy', '年', 'mm', '月', 'dd', '日']),
              style: TextStyle(
                fontSize: 12.w,
                color: COLOR.color_959595,
              ),
            ),
            Expanded(
              child: data.status == 1 || data.status == 3
                  ? Text(
                      data.status == 1 ? "待审核" : "审核未通过",
                      style: TextStyle(
                        color:
                            data.status == 1 ? COLOR.color_4B8AFF : COLOR.black,
                        fontSize: 12.w,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.right,
                    )
                  : const SizedBox.shrink(),
            )
          ],
        ).marginOnly(top: 16.w),
        Row(
          children: <Widget>[
            Container(
              width: 2.w,
              height: 253.w,
              color: COLOR.color_ff0331,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    data.title ?? '',
                    style: TextStyle(
                      fontSize: 16.w,
                      color: COLOR.color_333333,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ).marginOnly(top: 16.w),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 15.w,
                          color: COLOR.color_333333,
                          height: 1.6,
                        ),
                        children: <InlineSpan>[
                          WidgetSpan(
                            child: data.featured == true
                                ? Image.asset(
                                    AppImagePath.community_featured,
                                    width: 38.w,
                                    height: 24.w,
                                  ).marginOnly(right: 7.w)
                                : const SizedBox.shrink(),
                          ),
                          TextSpan(
                            text: data.title ?? '',
                          ),
                        ],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ).marginOnly(top: 3.w),
                  CommunityPictureCell(
                    data: data,
                    width: 109,
                    height: 109,
                  ).marginOnly(top: 16.w),
                  CommunityBottomCell(
                    data: data,
                  ),
                ],
              ).marginOnly(left: 14.w),
            )
          ],
        ).marginOnly(top: 16.w),
        SizedBox(height: 16.w),
        data.status == 1
            ? Text(
                data.notPass ?? "",
                style: TextStyle(
                  color: COLOR.black,
                  fontSize: 12.w,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.start,
              )
            : const SizedBox.shrink(),
      ],
    ).marginOnly(left: 16.w, right: 16.w).onOpaqueTap(() {
      Get.toCommunityDetail(dynamicId: data.dynamicId ?? 0);
    });
  }
}
