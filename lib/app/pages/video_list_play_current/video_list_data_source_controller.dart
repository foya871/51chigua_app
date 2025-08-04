/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 16:55:00
 * @LastEditTime: 2024-11-07 20:42:37
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/video_list_play_current/video_current_play_controller.dart
 */

import 'package:chigua_app/app/model/video_base_model.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';
import '../../api/api.dart';

class VideoListDataSourceController extends BaseRefreshController
    with BaseRefreshPageCounter {
  ///数据源
  List<VideoBaseModel> items = List<VideoBaseModel>.of([]);
  final _pageSize = 30;
  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final arr = await Api.fetchClassifyVideos(
        classifyId: 2, pageSize: _pageSize, page: page);
    if (arr == null || arr.isEmpty) {
      return IndicatorResult.fail;
    }
    items = arr;
    incPage();
    update();
    return IndicatorResult.success;
  }
}
