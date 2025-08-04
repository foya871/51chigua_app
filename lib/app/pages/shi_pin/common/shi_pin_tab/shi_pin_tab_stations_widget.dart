/*
 * @Author: wdz
 * @Date: 2025-07-26 19:34:32
 * @LastEditTime: 2025-07-29 00:12:44
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/shi_pin/common/shi_pin_tab/shi_pin_tab_stations_widget.dart
 */
import 'package:chigua_app/app/pages/shi_pin/common/base/shi_pin_entry_cell.dart';
import 'package:chigua_app/app/pages/shi_pin/common/base/shi_pin_footer.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/common/components/ad_banner/top_icon_ad.dart';
import 'package:chigua_app/common/utils/enum.dart';

import '../../../../../common/components/ad_banner/ad_banner.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_stations_controller.dart';
import '../../../../../common/components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../../common/components/no_more/no_data_sliver_list.dart';
import '../../../../../common/components/short_widget/station_base_cell.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chigua_app/common/utils/extension.dart';

class ShiPinTabStationsWidget extends ShiPinTabBaseWidget {
  const ShiPinTabStationsWidget({super.key, required super.controllerTag});

  Widget _buildBody(ShiPinTabStationsController _) {
    return CustomScrollView(
      slivers: [
        SizedBox(height: 7.w).sliver,
        const AdBanner(adress: AdApiType.TOP_BANNER).sliver,
        SizedBox(height: 10.w).sliver,
        const ShiPinEntryCell().sliver,
        SizedBox(height: 19.w).sliver,
        Obx(
          () => NoDataSliverList.separated(
            itemCount: _.data.length,
            itemBuilder: (ctx, i) => StationBaseCell(_.data[i]),
            separatorBuilder: (ctx, i) => 20.verticalSpace,
            noData: _.dataInited,
          ),
        ),
      ],
    ).baseMarginHorizontal;
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabStationsController>(tag: controllerTag);
    return BaseRefreshSimpleWidget(
      _,
      footer: ShiPinFooter(),
      child: _buildBody(_),
    );
  }
}
