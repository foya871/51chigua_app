import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../../common/assets/styles.dart';
import '../../../../../common/components/ad_banner/ad_banner.dart';
import '../../../../../common/components/ad_banner/top_icon_ad.dart';
import '../../../../../common/components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../../common/utils/enum.dart';
import '../../../../../common/utils/extension.dart';
import '../../../video_list_play_current/video_current_cell.dart';
import '../base/shi_pin_entry_cell.dart';
import '../base/shi_pin_footer.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_videos_tuijian_controller.dart';

class ShiPinTabVideosTuijianWidget extends ShiPinTabBaseWidget {
  const ShiPinTabVideosTuijianWidget({super.key, required super.controllerTag});

  Widget _buildTuiJianRow() {
    return Row(
      children: [
        Image.asset(AppImagePath.shi_pin_tuijian_star,
            width: 30.w, height: 30.w),
        Text(
          '泉哥鉴逼',
          style: TextStyle(
            fontSize: Styles.fontSize.l,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          '天天鉴不停',
          style: TextStyle(
            fontSize: Styles.fontSize.sm,
            color: Styles.color.dustGrayBg,
          ),
        )
      ].joinWidth(6.w),
    );
// .onTap(() => Get.toNamed(Routes.currentPlayList));
  }

  Widget _buildSliverVideos(ShiPinTabVideosTuijianController _) {
    return Obx(
      () => SliverList.separated(
        itemCount: _.data.length,
        // itemBuilder: (ctx, i) => VideoBaseCell.bigSw(_.data[i]),
        itemBuilder: (ctx, i) => VideoCurrentCell(model: _.data[i]),
        separatorBuilder: (ctx, i) => SizedBox(height: 13.w),
      ),
    );
  }

  Widget _buildBody(ShiPinTabVideosTuijianController _) {
    return CustomScrollView(
      slivers: [
        SizedBox(height: 7.w).sliver,
        const AdBanner(adress: AdApiType.TOP_BANNER)
            .baseMarginHorizontal
            .sliver,
        SizedBox(height: 10.w).sliver,
        const ShiPinEntryCell().baseMarginHorizontal.sliver,
        SizedBox(height: 19.w).sliver,
        _buildTuiJianRow().baseMarginHorizontal.sliver,
        SizedBox(height: 17.w).sliver,
        _buildSliverVideos(_),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabVideosTuijianController>(tag: controllerTag);
    return BaseRefreshSimpleWidget(
      _,
      footer: ShiPinFooter(),
      child: _buildBody(_),
    );
  }
}
