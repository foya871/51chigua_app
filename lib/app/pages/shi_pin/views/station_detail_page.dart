import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/ad/ad_enum.dart';
import 'package:chigua_app/common/components/ad/ad_utils.dart';
import 'package:chigua_app/common/components/ad_banner/insert_ad.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../common/components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../common/components/grid_view/heighted_grid_view.dart';
import '../../../../common/components/short_widget/video_base_cell.dart';
import '../../../../common/utils/extension.dart';
import '../controllers/station_detail_controller.dart';

class StationDetailPage extends GetView<StationDetailController> {
  const StationDetailPage({super.key});

  AppBar _buildAppBar() => AppBar(title: Text(controller.station.stationName));

  Widget _buildBody() {
    return CustomScrollView(
      slivers: [
        Obx(
          () {
            final data = controller.data;
            const place = AdApiType.ONE_COLUMN_WATERFALL_VERTICAL;
            final interval = adHelper.getInsertInterval(place);
            return HeightedGridView.sliver(
              crossAxisCount: 2,
              itemCount: adHelper.withAdLength(data.length, interval: interval),
              itemBuilder: (ctx, i) {
                final model = adHelper.modelByBuildIndex(
                  i,
                  models: data,
                  interval: interval,
                  place: place,
                );
                if (model is AdApiType) {
                  return InsertAd.fromPlaceholder(
                    place,
                    height: VideoBaseCell.smallImageHeight,
                    width: VideoBaseCell.smallWidth,
                    hasTitle: true,
                    fontSize: Styles.fontSize.s,
                    borderRadius: Styles.borderRadius.m,
                  ).marginTop(8.w);
                } else {
                  return VideoBaseCell.small(controller.data[i]);
                }
              },
              rowSepratorBuilder: (ctx, i) => 10.verticalSpace,
              noData: controller.dataInited,
            );
          },
        )
      ],
    ).baseMarginHorizontal;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: BaseRefreshSimpleWidget(controller, child: _buildBody()),
    );
  }
}
