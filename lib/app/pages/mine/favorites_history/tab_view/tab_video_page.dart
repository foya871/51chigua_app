import 'package:chigua_app/app/model/video_base_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/components/video_item_view.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../tab_controller/tab_video_page_controller.dart';

///视频
class TabVideoPage extends GetView<TabVideoPageController> {
  final String title;

  const TabVideoPage({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    controller.title.value = title;
    return KeepAliveWrapper(
      child: BaseRefreshWidget(
        controller,
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: PagedListView<int, VideoBaseModel>(
            pagingController: controller.pagingController,
            builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) => Padding(
                padding: EdgeInsets.only(bottom: 8.w),
                child: VideoItemView(model: item).onTap(() {
                  Get.toPlayVideo(videoId: item.videoId ?? 0);
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
