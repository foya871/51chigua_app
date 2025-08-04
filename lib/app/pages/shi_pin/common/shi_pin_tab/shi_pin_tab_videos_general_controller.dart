import 'package:chigua_app/common/components/base_refresh/base_refresh_share_tab_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_tab_key.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/api.dart';
import '../../../../model/video_base_model.dart';
import 'shi_pin_tab_base_controller.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithScrollOffset<VideoBaseModel> {
  final int classifyId;
  final int sortType;

  _DataKeeper({required this.classifyId, required this.sortType});

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchClassifyVideos(
      classifyId: classifyId,
      page: page,
      pageSize: _pageSize,
      sortType: sortType,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}

class ShiPinTabVideosGeneralController extends ShiPinTabShareTabController
    with GetSingleTickerProviderStateMixin {
  ShiPinTabVideosGeneralController(super.classify);

  static final sortTabs = ['最新', '热门', '热销'];
  static const sortTabIndexLatest = 0;
  static const sortTabIndexHot = 1;
  static const sortTabIndexSale = 2;

  static int getSortTypeByIndex(int tabIndex) {
    return switch (tabIndex) {
      sortTabIndexLatest => 1,
      sortTabIndexHot => 2,
      sortTabIndexSale => 3,
      _ => 1,
    };
  }

  late final TabController tabController;

  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithScrollOffset initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      classifyId: classify.classifyId,
      sortType: getSortTypeByIndex(key.index),
    );
  }

  @override
  void onInit() {
    tabController = TabController(length: sortTabs.length, vsync: this);
    currentTabKey = BaseRefreshTabIndexKey(tabController.index);
    tabController.addListener(() {
      onTabChange(BaseRefreshTabIndexKey(tabController.index));
    });
    super.onInit();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
