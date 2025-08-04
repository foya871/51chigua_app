import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/comics/comics_base.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class TabComicsPageController extends BaseRefreshController
    with BaseRefreshPageCounter, GetSingleTickerProviderStateMixin {
  var title = "".obs;
  final PagingController<int, ComicsBaseModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getComicsList(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getComicsList();
  }

  Future<IndicatorResult> getComicsList({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = title.value == "我的喜欢"
          ? await Api.getComicsLikes(page: page)
          : await Api.getUserWatchRecords(
              searchType: 4,
              page: page,
              complete: ComicsBaseModel.fromJson,
            );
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
