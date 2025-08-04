/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 14:19:38
 * @LastEditTime: 2024-11-14 17:37:19
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/views/av_comments_box.dart
 */
import 'package:chigua_app/app/pages/home/hot_search.dart';
import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/circle_image.dart';
import 'package:chigua_app/common/components/image_upload/image_comm.dart';
import 'package:chigua_app/common/http/api_code.dart';
import 'package:chigua_app/common/http/api_error_code_wrap.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../common/components/easy_toast.dart';
import '../../../../common/http/api_service.dart';
import '../../../model/comment/comment_video_send_model.dart';
import 'av_comment_list.dart';

class AvCommentsBox extends StatefulWidget {
  final VideoPlayController vc;
  const AvCommentsBox({super.key, required this.vc});

  @override
  State<StatefulWidget> createState() {
    return AvCommentsBoxState();
  }
}

class AvCommentsBoxState extends State<AvCommentsBox> {
  @override
  void dispose() {
    commTextController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  VideoPlayController get vc => widget.vc;

  TextEditingController commTextController = TextEditingController();
  String defalutText = '一起拍砖灌水';
  FocusNode focusNode = FocusNode();
  CommentVideoSendModel params = CommentVideoSendModel.fromJson({});

  //评论
  Future handleComment() async {
    params.content = commTextController.text;
    params.videoId = vc.video.value.videoId ?? 0;

    if (params.content!.isEmpty && params.img == null) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    try {
      await httpInstance.post(
        url: 'video/saveComment',
        body: params.toJson(),
      );
      params = CommentVideoSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      var isVIP = Get.find<UserService>().isVIP;
      EasyToast.show('评论成功${isVIP ? '' : '请等待审核'}');
    } catch (_) {
      final e = ApiErrorWrap.wrap(_);
      final code = e.code ?? 0;
      if (code == ApiCode.goldLack) {}
    }
    commTextController.text = '';
    focusNode.unfocus();
  }

  _buildBottom() {
    final logo = Get.find<UserService>().user.logo ?? '';
    return SizedBox(
      width: double.infinity,
      height: 73.w,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleImage.network(
            logo,
            size: 36.w,
          ),
          _buildInput(),
          _buildImgSend(),
          _buildSendBtn(),
        ],
      ).marginHorizontal(16.w),
    ).marginBottom(15);
  }

  _buildInput() {
    return Expanded(
      child: Container(
        height: 36.w,
        decoration: BoxDecoration(
          color: COLOR.hexColor("#ededed"),
          borderRadius: BorderRadius.circular(18.w),
        ),
        child: TextField(
          focusNode: focusNode,
          maxLines: 1,
          style: TextStyle(color: Colors.black, fontSize: 13.w),
          controller: commTextController,
          onSubmitted: (value) {
            params.content = value;
            handleComment();
          },
          decoration: InputDecoration(
              contentPadding: EdgeInsets.only(bottom: 18.w, left: 16.w),
              hintText: defalutText,
              hintStyle:
                  TextStyle(color: COLOR.hexColor('#908c9b'), fontSize: 12.w),
              enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
              focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
        ),
      ).marginOnly(left: 15.w),
    );
  }

  _buildImgSend() {
    return ImageComm(
      limit: 3,
      success: (List<String> items) {
        params.img = items;
      },
    ).marginOnly(left: 12.w);
  }

  _buildSendBtn() {
    return Image.asset(
      AppImagePath.player_comment_send,
      width: 26.w,
      height: 26.w,
    ).marginLeft(16.w).onTap(handleComment);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const HotSearch(title: '近期热议').marginTop(10.w),
        Expanded(
          child: SizedBox(
            height: double.infinity,
            child: CustomScrollView(
              slivers: [
                AvCommentList(
                    reply: (CommentVideoSendModel m, String name) {
                      defalutText = '回复@$name';
                      params = m;
                      focusNode.requestFocus();
                      if (mounted) {
                        setState(() {});
                      }
                    },
                    videoId: vc.video.value.videoId ?? 0),
              ],
            ),
          ).marginSymmetric(horizontal: 16.w, vertical: 12.w),
        ),
        _buildBottom(),
      ],
    ).onOpaqueTap(() {
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }
}
