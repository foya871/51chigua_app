import 'package:chigua_app/generate/app_image_path.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:chigua_app/common/components/circle_image.dart';
import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/community/community_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/common/utils/utils.dart';

class CommunityTopCell extends StatefulWidget {
  final CommunityModel data;

  const CommunityTopCell({super.key, required this.data});

  @override
  State createState() => _CommunityTopCellState();
}

class _CommunityTopCellState extends State<CommunityTopCell> {
  Future communityAttention(int toUserId, bool isAttention) async {
    final result = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (result) {
      setState(() {
        widget.data.isAttention = !isAttention;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String nickName = widget.data.nickName ?? '';
    String displayText =
        nickName.length > 10 ? '${nickName.substring(0, 10)}...' : nickName;
    return Row(
      children: <Widget>[
        Expanded(
          child: Row(
            children: <Widget>[
              CircleImage.network(
                widget.data.logo ?? '',
                size: 40.w,
              ).onOpaqueTap(() {
                Get.toBloggerDetail(userId: widget.data.userId ?? 0);
              }),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          displayText,
                          style: TextStyle(
                            fontSize: 16.w,
                            color: COLOR.color_333333,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Visibility(
                          maintainSize: false,
                          maintainAnimation: true,
                          maintainState: true,
                          maintainInteractivity: false,
                          visible: widget.data.blogger == true,
                          child: Image.asset(
                            AppImagePath.blogger_certification,
                            width: 10.w,
                            height: 10.w,
                          ).marginOnly(left: 5.w, top: 3.w),
                        ),
                      ],
                    ),
                    Text(
                      Utils.dateAgoUp(widget.data.checkAt ?? ''),
                      style: TextStyle(
                        fontSize: 12.w,
                        color: COLOR.color_959595,
                      ),
                    ),
                  ],
                ).marginOnly(left: 6.w),
              ),
            ],
          ),
        ),
        Row(
          children: <Widget>[
            Visibility(
              maintainSize: false,
              maintainAnimation: true,
              maintainState: true,
              maintainInteractivity: false,
              visible: widget.data.topDynamic == true,
              child: Image.asset(
                AppImagePath.community_pin_to_top,
                width: 38.w,
                height: 24.w,
              ),
            ),
            Visibility(
              maintainSize: false,
              maintainAnimation: true,
              maintainState: true,
              maintainInteractivity: false,
              visible: widget.data.featured == true,
              child: Image.asset(
                AppImagePath.community_featured,
                width: 38.w,
                height: 24.w,
              ).marginOnly(left: 12.w),
            ),
            Visibility(
              maintainSize: false,
              maintainAnimation: true,
              maintainState: true,
              maintainInteractivity: false,
              visible: widget.data.dynamicMark == 2,
              child: Image.asset(
                widget.data.isAttention == true
                    ? AppImagePath.community_transparent
                    : AppImagePath.community_subscription_default,
                width: 38.w,
                height: 24.w,
              ).marginOnly(left: 12.w),
            ),
          ],
        ),
      ],
    );
  }
}
