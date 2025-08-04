import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/adult_game_model/adult_game_model.dart';
import 'package:chigua_app/app/model/video_base_model.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PurchasesPageController extends BaseRefreshController
    with BaseRefreshPageCounter, GetSingleTickerProviderStateMixin {
  late final TabController tabController;
  final PagingController<int, VideoBaseModel> pagingVideoController =
      PagingController(firstPageKey: 1);
  final PagingController<int, AdultGameModel> pagingGameController =
      PagingController(firstPageKey: 1);
  final List<Tab> tabs = const [
    Tab(text: '视频'),
    Tab(text: '游戏'),
  ];

  @override
  void onInit() {
    super.onInit();
    tabController =
        TabController(length: tabs.length, vsync: this, initialIndex: 0);
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await initHttpDatas(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await initHttpDatas();
  }

  Future<IndicatorResult> initHttpDatas({bool isRefresh = false}) {
    int currentTabIndex = tabController.index;
    if (currentTabIndex == 0) {
      return getBuyVideoRecord(isRefresh: isRefresh);
    } else {
      return getBuyGameRecord(isRefresh: isRefresh);
    }
  }

  Future<IndicatorResult> getBuyVideoRecord({bool isRefresh = false}) async {
    try {
      final response = await Api.getBuyVideoRecord(page: page);
      if (response.isNotEmpty) {
        if (isRefresh) {
          pagingVideoController.refresh();
        }
        pagingVideoController.appendPage(response, page);
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingVideoController.appendLastPage([]);
          return IndicatorResult.success;
        } else {
          pagingVideoController.appendLastPage([]);
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  Future<IndicatorResult> getBuyGameRecord({bool isRefresh = false}) async {
    try {
      final response = await Api.getBuyGameRecord(page: page);
      if (response.isNotEmpty) {
        if (isRefresh) {
          pagingGameController.refresh();
        }
        pagingGameController.appendPage(response, page);
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingVideoController.appendLastPage([]);
          return IndicatorResult.success;
        } else {
          pagingVideoController.appendLastPage([]);
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  @override
  void onClose() {
    tabController.dispose(); // 关闭控制器
    super.onClose();
  }
}
