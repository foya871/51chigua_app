import 'package:chigua_app/common/components/base_refresh/base_refresh_page_counter.dart';
import 'package:chigua_app/app/model/community/community_model.dart';
import 'package:chigua_app/common/components/easy_toast.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/user/user_info_model.dart';

class BloggerDetailPageController extends GetxController
    with BaseRefreshPageCounter {
  bool _requesting = false;
  var userId = 0.obs;
  var userInfo = UserInfo.fromJson({}).obs;
  var score = 0.obs;
  var score01 = false.obs;
  var score02 = false.obs;
  var score03 = false.obs;
  var score04 = false.obs;
  var score05 = false.obs;

  final _pageSize = 10;
  var communityList = <CommunityModel>[].obs;
  var selectedIndex = 0.obs;
  var shouldShowDialog = false.obs;

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      userId.value = int.tryParse(Get.parameters['userId'] ?? '') ?? 0;
      getUserInfo(userId.value);
      onRefresh();
    }
    super.onInit();
  }

  Future getUserInfo(int userId) async {
    final result = await Api.getUserInfo(
      userId: userId,
    );

    if (result != null) {
      userInfo.value = result;
      score.value = userInfo.value.worksScore ?? 0;
      setScore(score.value);
    }
  }

  Future attention() async {
    if (_requesting) {
      return;
    }
    _requesting = true;

    final result = await Api.toogleAttentionUser(userInfo.value.userId!,
        attention: userInfo.value.attentionHe!);
    _requesting = false;
    if (result) {
      bool attentionHe = userInfo.value.attentionHe!;
      userInfo.update((user) {
        user?.attentionHe = !attentionHe;
      });
      userInfo.refresh();
    }
  }

  Future bloggerScore(int score, int toUserId) async {
    if (score == 0) {
      EasyToast.show('请为作品评分');
      return;
    }
    final result = await Api.bloggerScore(
      score: score,
      toUserId: toUserId,
    );

    if (result) {
      EasyToast.show('评分成功');
    }
  }

  void setScore(int mark) {
    score.value = mark;
    switch (mark) {
      case 1:
        score01.value = true;
        score02.value = false;
        score03.value = false;
        score04.value = false;
        score05.value = false;
        break;

      case 2:
        score01.value = true;
        score02.value = true;
        score03.value = false;
        score04.value = false;
        score05.value = false;
        break;

      case 3:
        score01.value = true;
        score02.value = true;
        score03.value = true;
        score04.value = false;
        score05.value = false;
        break;

      case 4:
        score01.value = true;
        score02.value = true;
        score03.value = true;
        score04.value = true;
        score05.value = false;
        break;

      case 5:
        score01.value = true;
        score02.value = true;
        score03.value = true;
        score04.value = true;
        score05.value = true;
        break;
    }
  }

  Future<IndicatorResult> onRefresh() async {
    shouldShowDialog.value = true;
    resetPage();
    final result = await Api.getPersonDynamicList(
      userId: userId.value,
      type: selectedIndex.value,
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

  Future<IndicatorResult> onLoad() async {
    final result = await Api.getPersonDynamicList(
      userId: userId.value,
      type: selectedIndex.value,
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

  Future<IndicatorResult> refreshData(int index) async {
    shouldShowDialog.value = true;
    selectedIndex.value = index;
    resetPage();
    final result = await Api.getPersonDynamicList(
      userId: userId.value,
      type: selectedIndex.value,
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

  void _setList(List<CommunityModel>? list) {
    communityList.clear();
    _addList(list);
  }

  void _addList(List<CommunityModel>? list) {
    if (null != list && list.isNotEmpty) {
      communityList.addAll(list);
    }
    shouldShowDialog.value = false;
  }
}
