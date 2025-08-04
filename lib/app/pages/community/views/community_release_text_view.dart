/*
 * @Author: wangdazhuang
 * @Date: 2024-11-09 10:56:35
 * @LastEditTime: 2024-11-22 17:34:29
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/community/views/community_release_text_view.dart
 */
import 'package:chigua_app/app/model/community/community_release_content_model.dart';
import 'package:chigua_app/app/pages/community/controllers/community_release_page_controller.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

class CommunityReleaseTextView extends StatefulWidget {
  const CommunityReleaseTextView(
      {super.key, required this.controller, required this.model});

  final CommunityReleasePageController controller;
  final CommunityReleaseContentModel model;

  @override
  State createState() {
    return _CommunityReleaseTextViewState();
  }
}

class _CommunityReleaseTextViewState extends State<CommunityReleaseTextView> {
  final TextEditingController contentTextController = TextEditingController();
  final FocusNode focusNode = FocusNode();

  @override
  void initState() {
    focusNode.addListener(() {
      final txt = contentTextController.text;
      if (!focusNode.hasFocus) {
        widget.controller.updateOrAddText(widget.model, txt);
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    contentTextController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '正文',
          style: TextStyle(
            color: COLOR.color_333333,
            fontSize: 16.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        TextField(
          focusNode: focusNode,
          controller: contentTextController,
          maxLines: null,
          style: TextStyle(
            color: COLOR.color_333333,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(top: 10.w, bottom: 10.w),
            hintText: '请输入文案',
            hintStyle: TextStyle(
              color: COLOR.color_b0b0b0,
              fontSize: 14.w,
            ),
            enabledBorder: UnderlineInputBorder(
                borderSide:
                    BorderSide(color: COLOR.color_40b0b0b0, width: 1.w)),
            focusedBorder: UnderlineInputBorder(
                borderSide:
                    BorderSide(color: COLOR.color_40b0b0b0, width: 1.w)),
          ),
        ),
      ],
    ).marginOnly(top: 24.w);
  }
}
