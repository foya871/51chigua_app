import 'package:chigua_app/app/model/mine/message_conter_model.dart';
import 'package:chigua_app/app/pages/mine/message_center/tab_controller/tab_subscriptions_page_controller.dart';
import 'package:chigua_app/app/pages/mine/message_center/tab_view/item_message_view.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

///订阅通知
class TabSubscriptionsPage extends GetView<TabSubscriptionsPageController> {
  const TabSubscriptionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: BaseRefreshWidget(
        controller,
        child: PagedListView<int, MessageConterModel>(
          pagingController: controller.pagingController,
          builderDelegate: PagedChildBuilderDelegate<MessageConterModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) {
              return ItemMessageView(model: value);
            },
          ),
        ),
      ),
    );
  }
}
