import 'package:chigua_app/app/model/chigua/chigua_baseModel.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/news/news_cell.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../tab_controller/tab_chigua_page_controller.dart';

///吃瓜
class TabChiguaPage extends GetView<TabChiguaPageController> {
  final String title;

  const TabChiguaPage({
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
          child: PagedListView<int, ChiguaBaseModel>(
            pagingController: controller.pagingController,
            builderDelegate: PagedChildBuilderDelegate<ChiguaBaseModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) => Padding(
                padding: EdgeInsets.only(bottom: 8.w),
                child: NewsCell(
                  data: item,
                  name: "",
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
