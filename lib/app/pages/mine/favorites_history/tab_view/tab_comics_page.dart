import 'package:chigua_app/app/model/comics/comics_base.dart';
import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/comics/comics_item_view.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../tab_controller/tab_comics_page_controller.dart';

///漫画
class TabComicsPage extends GetView<TabComicsPageController> {
  final String title;

  const TabComicsPage({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    controller.title.value = title;
    return KeepAliveWrapper(
      child: BaseRefreshWidget(
        controller,
        child: PagedGridView(
          padding: EdgeInsets.all(16.w),
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          pagingController: controller.pagingController,
          builderDelegate: PagedChildBuilderDelegate<ComicsBaseModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) {
              return InkWell(
                onTap: () {
                  Get.toComicPlay(comicsId: value.comicsId ?? 0);
                },
                child: ComicsItemView(comics: value),
              );
            },
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14.w,
              crossAxisSpacing: 14.w,
              childAspectRatio: 1.w / 1.71.w),
        ),
      ),
    );
  }
}
