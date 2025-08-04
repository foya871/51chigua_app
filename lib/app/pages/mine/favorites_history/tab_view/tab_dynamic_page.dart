import 'package:chigua_app/app/model/community/community_model.dart';
import 'package:chigua_app/app/pages/community/views/community_cell.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../tab_controller/tab_dynamic_page_controller.dart';

///动态
class TabDynamicPage extends GetView<TabDynamicPageController> {
  final String title;

  const TabDynamicPage({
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
          child: PagedListView<int, CommunityModel>(
            pagingController: controller.pagingController,
            builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) => Padding(
                padding: EdgeInsets.only(bottom: 8.w),
                child: CommunityCell(data: item).onTap(() {
                  Get.toCommunityDetail(dynamicId: item.dynamicId ?? 0);
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
