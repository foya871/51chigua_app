import 'package:chigua_app/app/model/mine/message_conter_model.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/app_utils.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemMessageView extends StatelessWidget {
  final MessageConterModel model;

  const ItemMessageView({
    super.key,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 16.w),
      child: Column(
        children: [
          //用户信息
          _itemUserInfoView(),
          //如果是 加入我的粉丝团||关注了  就不需要边距了
          SizedBox(
              height: model.informationType == 5 || model.informationType == 7
                  ? 0
                  : 10.w),
          //回复内容
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(left: 70.w, right: 16.w),
            child: model.informationType != 4
                ? const SizedBox.shrink()
                : TextView(
                    model.content ?? "",
                    textSize: 15.w,
                    textColor: COLOR.color_333333,
                    textAlign: TextAlign.start,
                  ),
          ),
          SizedBox(height: model.informationType == 4 ? 10.w : 0),
          //content
          model.informationType == 5 || model.informationType == 7
              ? const SizedBox.shrink()
              : _itemVideoOrImageView(),
          //如果是回复，要有回复按钮
          SizedBox(height: model.informationType == 4 ? 10.w : 0),
          model.informationType != 4
              ? const SizedBox.shrink()
              : _itemReplyButtonView(),
        ],
      ),
    );
  }

  ///用户信息
  _itemUserInfoView() {
    return Container(
      width: double.infinity,
      height: 44.w,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          ImageView(
            model.producerLogo ?? "",
            width: 44.w,
            height: 44.w,
            fit: BoxFit.cover,
            borderRadius: BorderRadius.circular(22.w),
          ),
          SizedBox(width: 10.w),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  TextView(
                    model.producerName ?? "",
                    textSize: 16.w,
                    textColor: COLOR.color_333333,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(width: 10.w),
                  TextView(
                    model.msgActionDesc ?? "",
                    textSize: 16.w,
                    textColor: COLOR.color_333333,
                  ),
                  SizedBox(width: 7.w),
                  model.informationType != 5 || model.informationType != 7
                      ? const SizedBox.shrink()
                      : ImageView(
                          AppUtils.getUserVipType(model.ticketType ?? 0),
                          width: 60.w,
                          height: 15.w,
                          fit: BoxFit.contain,
                        ),
                ],
              ),
              TextView(
                Utils.dateAgo(model.updatedAt ?? ""),
                textSize: 12.w,
                textColor: COLOR.color_959595,
              ),
            ],
          ),
        ],
      ),
    );
  }

  ///视频、图片、纯文字
  _itemVideoOrImageView() {
    return Container(
      height: 60.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: COLOR.color_F0F0F0,
        borderRadius: BorderRadius.circular(8.w),
      ),
      margin: EdgeInsets.only(left: 70.w, right: 16.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          model.quoteMsg?.quoteSubContent == null ||
                  model.quoteMsg?.quoteSubContent?.toString() == ""
              ? const SizedBox.shrink()
              : Stack(
                  alignment: Alignment.center,
                  children: [
                    ImageView(
                      model.quoteMsg?.quoteSubImg ?? "",
                      width: 50.w,
                      height: 50.w,
                      fit: BoxFit.cover,
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                    model.quoteMsg?.quoteSubImgType == 2
                        ? const SizedBox.shrink()
                        : ImageView(
                            AppImagePath.mine_download_continue,
                            width: 16.w,
                            height: 16.w,
                          ),
                  ],
                ),
          SizedBox(width: model.quoteMsg?.quoteSubImgType == 0 ? 0 : 10.w),
          TextView(
            getquoteSubText(model.quoteMsg?.quoteSubType ?? 0),
            textSize: 14.w,
            textColor: COLOR.color_333333,
          ),
        ],
      ),
    );
  }

  _itemReplyButtonView() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        width: 60.w,
        height: 30.w,
        margin: EdgeInsets.only(left: 70.w),
        decoration: BoxDecoration(
          color: COLOR.color_F0F0F0,
          borderRadius: BorderRadius.circular(30.w),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextView(
              "回复",
              textSize: 13.w,
              textColor: COLOR.color_333333,
            ),
            SizedBox(
              width: 3.w,
            ),
            Icon(
              CupertinoIcons.chevron_right,
              size: 12.w,
              color: COLOR.color_333333,
            ),
          ],
        ),
      ),
    );
  }

  ///已读通知
  _itemMarkAsReadView() {
    return Container(
      height: 36.w,
      color: COLOR.color_F0F0F0,
      alignment: Alignment.center,
      child: TextView(
        "-以下是已读通知-",
        textSize: 14.w,
        textColor: COLOR.color_B0B0B0,
      ),
    );
  }

  String getquoteSubText(int quoteSubType) {
    String quoteSubTypeText = "";
    if (quoteSubType == 1) {
      quoteSubTypeText = "我的视频";
    }
    if (quoteSubType == 2) {
      quoteSubTypeText = "我的帖子";
    }
    if (quoteSubType == 3) {
      quoteSubTypeText = "我的求片";
    }
    if (quoteSubType == 4) {
      quoteSubTypeText = "我的推片";
    }
    if (quoteSubType == 5) {
      quoteSubTypeText = "我的评论";
    }
    return "[$quoteSubTypeText]  ${model.quoteMsg?.quoteSubContent ?? ""}";
  }
}
