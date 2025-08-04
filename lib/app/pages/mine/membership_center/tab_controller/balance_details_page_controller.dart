import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/mine/balance_details_model.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class BalanceDetailsPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, BalanceDetailsModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void onInit() {
    super.onInit();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getBalanceDetails(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getBalanceDetails();
  }

  Future<IndicatorResult> getBalanceDetails({bool isRefresh = false}) async {
    try {
      final response = await Api.getBalanceDetails(page: page);
      if (response.isNotEmpty) {
        if (isRefresh) {
          pagingController.refresh();
        }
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
