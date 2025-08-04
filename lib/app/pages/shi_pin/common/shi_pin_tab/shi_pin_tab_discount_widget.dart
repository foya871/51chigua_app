import 'package:chigua_app/app/pages/shi_pin/common/base/shi_pin_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../../common/assets/styles.dart';
import '../../../../../common/components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../../common/components/countdown/one_row_countdown.dart';
import '../../../../../common/components/shapes/sharp_rectangle_clipper.dart';
import '../../../../../common/components/shapes/sharp_rectangle_widget.dart';
import '../../../../../common/utils/extension.dart';
import '../../../video_list_play_current/video_current_cell.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_discount_controller.dart';

class ShiPinTabDiscountWidget extends ShiPinTabBaseWidget {
  const ShiPinTabDiscountWidget({super.key, required super.controllerTag});

  Widget _buildHelpPopup(ShiPinTabDiscountController _) {
    return SharpRectangleWidget(
      sharpHeight: 8.w,
      sharpWidth: 7.w,
      radius: Styles.radius.s,
      axis: SharpRectangleAxis.top,
      sharpStartFraction: 0.93,
      child: Container(
        width: 232.w,
        height: 85.w,
        color: Colors.black.withOpacity(0.60),
        padding: EdgeInsets.only(
          left: 16.w,
          right: 16.w,
          top: 15.w,
          bottom: 8.w,
        ),
        child: Obx(() {
          return Text(
            '限时折扣视频是近期销量较高的视频限期三天以原价${_.model?.zhe}折销售,到期恢复原价',
            style: TextStyle(
              color: Styles.color.whiteText,
              fontSize: Styles.fontSize.sm,
              // fontWeight: FontWeight.w600,
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTop(ShiPinTabDiscountController _) {
    return Stack(
      children: [
        Image.asset(
          AppImagePath.shi_pin_discount_bg,
          width: double.infinity,
          height: 248.w,
        ),
        Positioned(
          top: 80.w,
          right: 16.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset(
                AppImagePath.shi_pin_discount_help,
                width: 24.w,
                height: 24.w,
              ).onTap(_.onTapHelp),
              SizedBox(height: 5.w),
              Obx(
                () => _.showHelp.value
                    ? _buildHelpPopup(_)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildCountdown(ShiPinTabDiscountController _) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '倒计时：',
          style: TextStyle(
            fontSize: Styles.fontSize.lm,
            fontWeight: FontWeight.bold,
          ),
        ),
        Obx(
          () => OneRowCountdown(
            key: UniqueKey(),
            duration: Duration(minutes: _.model?.remainMinutes ?? 0),
          ),
        ),
      ],
    );
  }

  Widget _buildSliverVideos(ShiPinTabDiscountController _) {
    return Obx(() {
      if (_.model == null) return const SizedBox.shrink().sliver;
      return SliverList.separated(
        itemCount: _.model!.videoList.length,
        itemBuilder: (ctx, i) => VideoCurrentCell.discount(
            model: _.model!.videoList[i], discountRate: _.model!.discountRate),
        separatorBuilder: (ctx, i) => SizedBox(height: 16.w),
      );
    });
  }

  Widget _buildBody(ShiPinTabDiscountController _) {
    return CustomScrollView(
      slivers: [
        _buildTop(_).sliver,
        _buildCountdown(_).sliver,
        SizedBox(height: 35.w).sliver,
        _buildSliverVideos(_),
        Obx(() {
          if (_.dataInited) {
            return ShiPinFooterWidget(dividerSpcing: 15.w).sliver;
          } else {
            return const SizedBox.shrink().sliver;
          }
        })
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabDiscountController>(tag: controllerTag);
    return BaseRefreshSimpleWidget(
      _,
      enableLoad: false,
      child: _buildBody(_),
    );
  }
}
