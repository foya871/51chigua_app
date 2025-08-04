import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tuple/tuple.dart';

import '../../../../common/components/base_refresh/simple_data_keeper.dart';
import '../../../../common/utils/consts.dart';
import '../../../../common/utils/extension.dart';
import '../../../api/api.dart';
import '../../../model/chigua/chigua_baseModel.dart';

const _rankTypeHot = 1;
const _rankTypeDay = 2;
const _rankTypeWeek = 3;
const _rankTypeMonth = 4;
const _useObs = true;
const _historyPageSize = 20;

class GossipRankHistoryPageController extends GetxController {
  static final List<String> tabs = ['榜单', '历史'];
  static const rankIndex = 0;
  static const historyIndex = 1;
  static final List<Tuple2<String, int>> rankTypeTabs = [
    const Tuple2('吃瓜热榜', _rankTypeHot),
    const Tuple2('日榜单', _rankTypeDay),
    const Tuple2('周榜单', _rankTypeWeek),
    const Tuple2('月榜单', _rankTypeMonth),
  ];
  static const rankTabHotIndex = 0;
  static const rankTabDayIndex = 1;
  static const rankTabWeekIndex = 2;
  static const rankTabMonthIndex = 3;
  static const rankTabDefaultIndex = rankTabHotIndex;

  final rankData = SimpleMapDataKeeper<int, ChiguaBaseModelWithIndex>(
    _useObs,
    keys: List.generate(rankTypeTabs.length, (i) => i),
  );
  final historyData = SimpleDataKeeper<ChiguaBaseModel>(_useObs);
  String historyKeywords = '';
  final historyDate = DateTime.now().obs;
  final historyERController = EasyRefreshController();
  final historyInputFocusNode = FocusNode();

  void onSelectHistoryDate(DateTime date) {
    if (date.isSameDay(historyDate.value)) return;
    historyDate.value = date;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      historyERController.callRefresh();
    });
  }

  void onInputFinish(String input) {
    historyKeywords = input;
    historyERController.callRefresh();
  }

  Future<IndicatorResult> onRefreshRankType(int rankTypeTabIndex) async {
    final type = rankTypeTabs[rankTypeTabIndex].item2;
    final resp = await Api.fetchGossipHotRank(type: type);
    if (resp == null) {
      return IndicatorResult.fail;
    }
    final data = ChiguaBaseModelWithIndex.fromList(resp);
    rankData.onRefreshSuccess(rankTypeTabIndex, data, noMore: true);
    return IndicatorResult.success;
  }

  Future<IndicatorResult> onRefreshHistory() async {
    final resp = await Api.fetchGossipList(
      page: Consts.pageFirst,
      pageSize: _historyPageSize,
      checkAt: historyDate.value.toString(),
      title: historyKeywords.isEmpty ? null : historyKeywords,
    );
    if (resp == null) {
      return IndicatorResult.fail;
    }
    final noMore = resp.length < _historyPageSize;
    historyData.onRefreshSuccess(resp, noMore: noMore);
    return IndicatorResult.success;
  }

  Future<IndicatorResult> onLoadHisotry() async {
    final resp = await Api.fetchGossipList(
      page: historyData.page,
      pageSize: _historyPageSize,
      title: '',
    );
    if (resp == null) {
      return IndicatorResult.fail;
    }
    final noMore = resp.length < _historyPageSize;
    historyData.onLoadSuccess(resp, noMore: noMore);
    if (noMore) {
      return IndicatorResult.noMore;
    }
    return IndicatorResult.success;
  }

  @override
  void onClose() {
    historyInputFocusNode.dispose();
    super.onClose();
  }
}
