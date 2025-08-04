import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/common/components/ad_banner/ad_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../common/components/ad_banner/top_icon_ad.dart';
import '../../../../../common/components/base_refresh/base_refresh_share_tab_widget.dart';
import '../../../../../common/components/no_more/no_data_sliver_list.dart';
import '../../../../../common/components/video_item_view.dart';
import '../../../../../common/utils/enum.dart';
import '../../../../../common/utils/extension.dart';
import '../../../../model/video_base_model.dart';
import '../../../../routes/routes.dart';
import '../base/shi_pin_footer.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_videos_general_controller.dart';

class ShiPinTabVideosGeneralWidget extends ShiPinTabBaseWidget {
  const ShiPinTabVideosGeneralWidget({super.key, required super.controllerTag});

  Widget _buildSliverVideos(ShiPinTabVideosGeneralController _) {
    return Obx(() {
      final data = _.getCurrentData<VideoBaseModel>();
      final dataInited = _.currentDataInited;
      return NoDataSliverList.separated(
        itemCount: data.length,
        itemBuilder: (ctx, i) => VideoItemView(model: data[i])
            .onTap(() => Get.toPlayVideo(videoId: data[i].videoId ?? 0)),
        separatorBuilder: (ctx, i) => SizedBox(height: 12.w),
        noData: dataInited,
      );
    });
  }

  Widget _buildAppBar(ShiPinTabVideosGeneralController _) {
    return ButtonsTabBar(
      controller: _.tabController,
      tabs: ShiPinTabVideosGeneralController.sortTabs
          .map((e) => Tab(text: e))
          .toList(),
      unselectedBackgroundColor: const Color(0xfff2f2f2),
      backgroundColor: const Color(0xffffe6e6),
      labelStyle: TextStyle(
        color: const Color(0xfff6535b),
        fontSize: 14.w,
        fontWeight: FontWeight.bold,
      ),
      unselectedLabelStyle: TextStyle(
        color: const Color(0xff1f1f1f),
        fontSize: 14.w,
        fontWeight: FontWeight.bold,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 29.w),
      labelSpacing: 10.w,
      height: 35.w,
      buttonMargin: EdgeInsets.symmetric(horizontal: 4.w),
      // center: true,
    );
  }

  Widget _buildBody(ShiPinTabVideosGeneralController _) {
    return CustomScrollView(
      slivers: [
        SizedBox(height: 7.w).sliver,
        const AdBanner(adress: AdApiType.TOP_BANNER)
            .baseMarginHorizontal
            .sliver,
        SizedBox(height: 10.w).sliver,
        _buildAppBar(_).marginHorizontal(12.w).sliver,
        SizedBox(height: 16.w).sliver,
        _buildSliverVideos(_).sliverPaddingHorizontal(16.w),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabVideosGeneralController>(tag: controllerTag);
    return BaseRefreshShareTabWidget(
      _,
      footer: ShiPinFooter(dividerSpcing: 15.w),
      child: _buildBody(_),
    );
  }
}
