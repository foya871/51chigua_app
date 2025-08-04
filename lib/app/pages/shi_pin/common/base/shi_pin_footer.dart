import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../../common/assets/styles.dart';
import '../../../../../common/components/divider/default_divider.dart';
import '../../../../../common/components/easy_button.dart';
import '../../../../../common/utils/extension.dart';
import '../../../../../common/utils/color.dart';
import '../../../main/controllers/main_controller.dart';

class ShiPinFooter extends CupertinoFooter {
  ShiPinFooter(
      {super.position = IndicatorPosition.above, double? dividerSpcing})
      : super(
          emptyWidget: ShiPinFooterWidget(dividerSpcing: dividerSpcing),
          triggerOffset: 118.w,
        );
}

class ShiPinFooterWidget extends StatelessWidget {
  final double? dividerSpcing;
  const ShiPinFooterWidget({super.key, required this.dividerSpcing});

  Widget _buildNoMore() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: dividerSpcing ?? 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 113.w,
            child: DefaultDivider(
              color: COLOR.color_333333.withOpacity(0.15),
            ),
          ),
          Text(
            '已经到底了哦',
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 16.w,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            width: 113.w,
            child: DefaultDivider(
              color: COLOR.color_333333.withOpacity(0.15),
            ),
          ),
          if (dividerSpcing != null) SizedBox(width: dividerSpcing),
        ],
      ),
    );
  }

  Widget _buildShowMore() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(image: AssetImage(AppImagePath.shi_pin_fab_bg)),
      ),
      width: double.infinity,
      padding: EdgeInsets.only(left: 18.w, right: 10.w),
      height: 50.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '点击就看更多骚逼 > > > >',
            style: TextStyle(
              color: const Color(0xfff75159),
              fontSize: 14.w,
              fontWeight: FontWeight.bold,
            ),
          ),
          EasyButton(
            '去品鉴',
            width: 117.w,
            height: 30.w,
            borderRadius: Styles.borderRadius.xl,
            backgroundColor: const Color(0xfff75159),
            textStyle: TextStyle(color: COLOR.white, fontSize: 11.w),
          )
        ],
      ).onOpaqueTap(() {
        Get.find<MainController>().changeToDiscover();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 25.w),
        _buildNoMore(),
        SizedBox(height: 14.w),
        _buildShowMore(),
      ],
    );
  }
}
