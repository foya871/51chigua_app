import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/community/community_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class DynamicPageController extends BaseRefreshController
    with BaseRefreshPageCounter, GetSingleTickerProviderStateMixin {
  late final TabController tabController;
  PageController pageController = PageController();

  final userService = Get.find<UserService>();

  final Map<int, PagingController<int, CommunityModel>> pagingControllers = {};
  final List<Tab> tabs = const [
    Tab(text: '已通过'),
    Tab(text: '审核中'),
    Tab(text: '未通过'),
  ];

  final Map<int, int> pageIndices = {
    0: 1, // "已通过"
    1: 1, // "审核中"
    2: 1, // "未通过"
  };

  @override
  void onInit() {
    super.onInit();
    tabController =
        TabController(length: tabs.length, vsync: this, initialIndex: 0);
    pageController.addListener(_onPageChanged);
    pagingControllers[0] = PagingController(firstPageKey: 1);
    pagingControllers[1] = PagingController(firstPageKey: 1);
    pagingControllers[2] = PagingController(firstPageKey: 1);
  }

  void _onPageChanged() {
    int currentPage = pageController.page?.round() ?? 0;
    if (currentPage != tabController.index) {
      tabController.index = currentPage;
    }
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getDynamicDatas(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getDynamicDatas();
  }

  Future<IndicatorResult> getDynamicDatas({bool isRefresh = false}) async {
    try {
      int currentTabIndex = tabController.index;

      if (isRefresh) {
        pageIndices[currentTabIndex] = 1;
        pagingControllers[currentTabIndex]?.refresh();
      } else {
        pageIndices[currentTabIndex] = pageIndices[currentTabIndex]! + 1;
      }

      int status = _getStatusForTab(currentTabIndex);

      final response = await Api.getDynamicStatus(
        userId: userService.user.userId ?? 0,
        type: 0,
        status: status,
        page: pageIndices[currentTabIndex]!,
        pageSize: 20,
      );

      if (response.isNotEmpty) {
        pagingControllers[currentTabIndex]
            ?.appendPage(response, pageIndices[currentTabIndex]!);
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingControllers[currentTabIndex]?.appendLastPage([]);
          return IndicatorResult.success;
        } else {
          pagingControllers[currentTabIndex]?.appendLastPage([]);
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  int _getStatusForTab(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return 2; // "已通过"
      case 1:
        return 1; // "审核中"
      case 2:
        return 3; // "未通过"
      default:
        return 0;
    }
  }

  @override
  void onClose() {
    pageController.removeListener(_onPageChanged);
    super.onClose();
  }
}
