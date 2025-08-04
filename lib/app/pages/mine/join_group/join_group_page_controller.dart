import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/common_image_title_model.dart';
import 'package:chigua_app/app/model/mine/official_community_model.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class JoinGroupPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, OfficialCommunityModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getOfficialCommunity(isRefresh: true);
  }

  ///加群开车
  Future<IndicatorResult> getOfficialCommunity({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingController.refresh();
      }
      final response = await Api.getOfficialCommunity();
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

  String getImageType(OfficialCommunityModel model) {
    if (model.groupType == 1) {
      return AppImagePath.mine_group_telegram;
    }
    if (model.groupType == 2) {
      return AppImagePath.mine_group_potato;
    }
    if (model.groupType == 5) {
      return AppImagePath.mine_group_enigma;
    }
    if (model.groupType == 1) {
      return AppImagePath.mine_group_telegram;
    }
    return "";
  }
}
