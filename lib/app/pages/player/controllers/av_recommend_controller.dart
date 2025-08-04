/*
 * @Author: wangdazhuang
 * @Date: 2024-08-29 19:31:14
 * @LastEditTime: 2024-11-05 21:51:20
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/controllers/av_recommend_controller.dart
 */

import 'package:chigua_app/app/model/video_base_model.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';

import '../../../api/api.dart';

class AvRecommendController extends BaseRefreshController
    with BaseRefreshPageCounter {
  List<VideoBaseModel> items = List<VideoBaseModel>.of([]);
  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final resp = await Api.fetchVideoDetailRcList();
    if (resp == null) {
      return IndicatorResult.fail;
    }
    incPage();
    _setList(resp);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    return IndicatorResult.noMore;
  }

  void _setList(List<VideoBaseModel>? list) {
    items.clear();
    _addList(list);
  }

  void _addList(List<VideoBaseModel>? list) {
    if (null != list && list.isNotEmpty) {
      items.addAll(list);
      update();
    }
  }
}
