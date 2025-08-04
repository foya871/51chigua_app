import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:chigua_app/common/components/dialog.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemGameView extends StatelessWidget {
  final String imagePath;
  final String gameName;
  final bool platformPC;
  final bool platformAndroid;
  final int totalPlays; //多少人玩过
  final String link; //链接
  final String benefitCode; //福利码

  const ItemGameView({
    super.key,
    required this.imagePath,
    required this.gameName,
    this.platformPC = false,
    this.platformAndroid = false,
    required this.totalPlays,
    required this.link,
    this.benefitCode = "",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 128.w,
      color: COLOR.white,
      child: Row(
        children: [
          //封面
          Expanded(
            flex: 1,
            child: ImageView(
              imagePath,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          //标题、时长、观看次数
          Expanded(flex: 2, child: _buildDetailsViews()),
        ],
      ),
    );
  }

  ///标题、端、多少人玩过
  Widget _buildDetailsViews() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            gameName,
            textSize: 14.w,
            textColor: COLOR.color_333333,
            fontWeight: FontWeight.w500,
            maxLines: 2,
          ),
          SizedBox(height: 10.w),
          //PC 安卓  多少人玩过
          _buildPlatformPlaysView(),
          SizedBox(height: 25.w),
          //复制链接 和  福利码
          _buildCopyAndBenefitCode(),
        ],
      ),
    );
  }

  _buildPlatformPlaysView() {
    return Row(
      children: [
        platformPC
            ? Container(
                width: 32.w,
                height: 16.w,
                decoration: BoxDecoration(
                  color: COLOR.color_E1E1E1,
                  borderRadius: BorderRadius.circular(3.w),
                ),
                child: TextView(
                  "PC",
                  textSize: 11.w,
                  textColor: COLOR.color_343636,
                ),
              )
            : const SizedBox(),
        SizedBox(width: platformPC ? 5.w : 0),
        platformAndroid
            ? Container(
                width: 32.w,
                height: 16.w,
                decoration: BoxDecoration(
                  color: COLOR.color_E1E1E1,
                  borderRadius: BorderRadius.circular(3.w),
                ),
                child: TextView(
                  "安卓",
                  textSize: 11.w,
                  textColor: COLOR.color_343636,
                ),
              )
            : const SizedBox(),
        Expanded(
          child: TextView(
            "已有$totalPlays玩过",
            textSize: 11.w,
            textColor: COLOR.color_343636,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  //复制链接 和  福利码
  _buildCopyAndBenefitCode() {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: InkWell(
            onTap: () async {
              try {
                if (link.isNotEmpty) {
                  await Clipboard.setData(ClipboardData(text: link));
                  showToast("复制成功");
                }
              } catch (e) {
                logger.e(e);
              }
            },
            child: Container(
              height: 22.w,
              decoration: BoxDecoration(
                color: COLOR.color_3797E3,
                borderRadius: BorderRadius.circular(3.w),
              ),
              alignment: Alignment.center,
              child: TextView(
                "复制链接",
                textSize: 11.w,
                textColor: COLOR.white,
              ),
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          flex: 1,
          child: InkWell(
            onTap: () async {
              try {
                if (benefitCode.isNotEmpty) {
                  await Clipboard.setData(ClipboardData(text: benefitCode));
                  showToast("复制成功：$benefitCode");
                }
              } catch (e) {
                logger.e(e);
              }
            },
            child: Container(
              height: 22.h,
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              decoration: BoxDecoration(
                color: COLOR.color_FFF1DE,
                borderRadius: BorderRadius.circular(3.w),
              ),
              alignment: Alignment.center,
              child: TextView(
                benefitCode,
                textSize: 11.w,
                textColor: COLOR.color_C06901,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
