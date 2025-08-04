import 'package:chigua_app/app/model/community/topic_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_page_counter.dart';
import 'package:chigua_app/app/api/api.dart';

const _pageSize = 10;

class TopicListPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final topics = <TopicModel>[].obs;
  var topic = ''.obs;

  void changeTopic(String str) {
    topic.value = str;
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final result = await Api.getTopicList(
      page: page,
      pageSize: _pageSize,
    );
    if (result == null) {
      return IndicatorResult.fail;
    }
    incPage();
    _setList(result);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    final result = await Api.getTopicList(
      page: page,
      pageSize: _pageSize,
    );
    if (result == null) {
      return IndicatorResult.fail;
    }

    _addList(result);
    if (result.length < _pageSize) {
      return IndicatorResult.noMore;
    }

    incPage();
    return IndicatorResult.success;
  }

  void _setList(List<TopicModel>? list) {
    topics.clear();
    _addList(list);
  }

  void _addList(List<TopicModel>? list) {
    if (null != list && list.isNotEmpty) {
      topics.addAll(list);
    }
  }
}
