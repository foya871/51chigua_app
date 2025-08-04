import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/mine/my_subscribe_model.dart';
import 'package:chigua_app/app/model/mine/subscribe_config_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SubscriptionsPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final userService = Get.find<UserService>();

  final PagingController<int, MySubscribeModel> pagingController =
      PagingController(firstPageKey: 1);
  Rx<SubscribeConfigModel> subscribeConfig = SubscribeConfigModel().obs;

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getMySubscribe(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getMySubscribe(isRefresh: false);
  }

  ///我的订阅列表
  Future<IndicatorResult> getMySubscribe({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = await Api.getMySubscribe();
      if (response.isNotEmpty) {
        pagingController.appendPage(response, page);
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingController.appendLastPage([]);
          return IndicatorResult.success;
        } else {
          pagingController.appendLastPage([]);
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
