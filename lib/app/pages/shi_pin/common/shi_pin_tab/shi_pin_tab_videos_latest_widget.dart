import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../../common/assets/styles.dart';
import '../../../../../common/components/ad_banner/ad_banner.dart';
import '../../../../../common/components/ad_banner/top_icon_ad.dart';
import '../../../../../common/components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../../common/components/no_more/no_data_sliver_list.dart';
import '../../../../../common/components/video_item_view.dart';
import '../../../../../common/utils/enum.dart';
import '../../../../../common/utils/extension.dart';
import '../../../../routes/routes.dart';
import '../base/shi_pin_footer.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_videos_latest_controller.dart';

class ShiPinTabVideosLatestWidget extends ShiPinTabBaseWidget {
  const ShiPinTabVideosLatestWidget({super.key, required super.controllerTag});

  Widget _buildLatestRow() {
    return Row(
      children: [
        Image.asset(AppImagePath.shi_pin_tuijian_star,
            width: 30.w, height: 30.w),
        Text(
          '每日新逼',
          style: TextStyle(
            fontSize: 20.w,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          '等你品鉴',
          style: TextStyle(
            fontSize: 14.w,
            color: Styles.color.dustGrayBg,
          ),
        )
      ].joinWidth(6.w),
    );
  }

  Widget _buildSilverVideoList(ShiPinTabVideosLatestController _) {
    return Obx(() {
      return NoDataSliverList.separated(
        itemCount: _.data.length,
        itemBuilder: (ctx, i) => VideoItemView(model: _.data[i])
            .onTap(() => Get.toPlayVideo(videoId: _.data[i].videoId ?? 0)),
        separatorBuilder: (ctx, i) => SizedBox(height: 12.w),
        noData: _.dataInited,
      );
    });
  }

  Widget _buildBody(ShiPinTabVideosLatestController _) {
    return CustomScrollView(
      slivers: [
        const AdBanner(adress: AdApiType.TOP_BANNER).sliver,
        SizedBox(height: 20.w).sliver,
        _buildLatestRow().sliver,
        SizedBox(height: 16.w).sliver,
        _buildSilverVideoList(_),
      ],
    ).baseMarginHorizontal;
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabVideosLatestController>(tag: controllerTag);
    return BaseRefreshSimpleWidget(
      _,
      footer: ShiPinFooter(dividerSpcing: 15.w),
      child: _buildBody(_),
    );
  }
}
