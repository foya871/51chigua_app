/*
 * @Author: wangdazhuang
 * @Date: 2024-11-04 19:54:24
 * @LastEditTime: 2024-11-05 14:19:03
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/views/av_feed_back.dart
 */

import 'package:chigua_app/app/model/play/video_detail_model.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/easy_toast.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

import '../../../api/api.dart';

class AvFeedBack extends StatefulWidget {
  final VoidCallback? tap;
  final VideoDetail video;
  const AvFeedBack({super.key, this.tap, required this.video});
  @override
  State<StatefulWidget> createState() => AvFeedBackState();
}

class AvFeedBackState extends State<AvFeedBack> {
  int type = 0;
  final items = ['不能播放', '内容不符', '视频卡顿'];
  Widget _buildTitle() {
    return Text("视频反馈",
            style: kTextStyle(COLOR.black,
                fontsize: 18.w, weight: FontWeight.w600))
        .paddingOnly(top: 22.w);
  }

  Widget _buildContent() {
    return Text(
      '''亲，若视频播放失败时请先尝试以下步骤:
1.手机里面有个【隐私空间】,劳烦您将本软件移动至【隐私空间】,并重新开启尝试播放
2.若使用wifi播放,请先关闭并尝试流量播放
3.若使用流量播放,请先关闭并尝试wifi播放以上操作若还是无法播放那在请您进入在线客服协助帮助''',
      style: TextStyle(
        height: 1.5.w,
        color: COLOR.color_999999,
        fontSize: 14.w,
      ),
    ).marginOnly(top: 10.w).marginSymmetric(horizontal: 20.w);
  }

  void _close() {
    SmartDialog.dismiss();
  }

  void _tapOk() async {
    _close();
    final r = await Api.feedbBackVideo(
        videoId: widget.video.videoId!, reasonType: type + 1);
    if (r) {
      EasyToast.show('''小主您的反馈已提交成功
小五马上处理''');
    }
  }

  _buildBtn() {
    return Container(
      width: 234.w,
      height: 41.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImagePath.player_btn_bg),
          repeat: ImageRepeat.noRepeat,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        '确定',
        style: kTextStyle(COLOR.white, fontsize: 16.w),
      ),
    ).onTap(_tapOk).marginOnly(top: 35.w);
  }

  void _tapItem(int index) {
    if (type != index) {
      type = index;
      if (mounted) {
        setState(() {});
      }
    }
  }

  _buildItems() {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      runSpacing: 15.w,
      crossAxisAlignment: WrapCrossAlignment.start,
      children: items.map((e) {
        final index = items.indexOf(e);
        return SizedBox(
          width: 135.w,
          child: Row(
            mainAxisAlignment:
                index == 1 ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                index == type
                    ? AppImagePath.player_check_y
                    : AppImagePath.player_check,
                width: 15.w,
                height: 15.w,
              ),
              SizedBox(width: 3.w),
              Text(
                e,
                style: kTextStyle(COLOR.color_333333, fontsize: 14.w),
              )
            ],
          ).onOpaqueTap(() {
            _tapItem(index);
          }),
        );
      }).toList(),
    ).marginHorizontal(20.w).marginOnly(top: 20.w);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 310.w,
      height: 400.w,
      decoration: BoxDecoration(
          color: COLOR.white, borderRadius: BorderRadius.circular(12.w)),
      child: Stack(
        children: [
          Positioned.fill(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildTitle(),
                _buildContent(),
                _buildItems(),
                _buildBtn(),
              ],
            ),
          ),
          Positioned(
            right: 20.w,
            top: 17.w,
            child: Icon(
              Icons.close_outlined,
              size: 25.w,
              color: COLOR.color_999999,
            ).onTap(_close),
          )
        ],
      ),
    );
  }
}
