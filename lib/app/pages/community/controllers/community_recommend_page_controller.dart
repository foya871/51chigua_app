import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/community/community_classify_model.dart';
import 'package:chigua_app/app/model/community/community_topic_model.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommunityRecommendPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var ads = <AdInfoModel>[].obs;
  var topics = <CommunityTopicModel>[].obs;
  var tabs = <CommunityClassifyModel>[].obs;
  var selectedIndex = 0.obs;
  late TabController tabController;

  @override
  void onInit() {
    List<AdInfoModel> list = AdUtils().getAdLoadInOrder(AdApiType.INSERT_ICON);
    ads.value = list;
    getHotTopic();
    getTabs();
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
    tabController.addListener(() {
      selectedIndex.value = tabController.index;
    });
  }

  @override
  void onClose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.onClose();
  }

  Future getHotTopic() async {
    final result = await Api.getHotTopic(hot: true);

    if (result != null) {
      topics.value = result;
    }
  }

  Future getTabs() async {
    tabs.add(CommunityClassifyModel.addTab('最新', 1, true));
    tabs.add(CommunityClassifyModel.addTab('热门', 2, false));
    tabs.add(CommunityClassifyModel.addTab('图文', 3, true));
    tabs.add(CommunityClassifyModel.addTab('视频', 4, true));
  }

  Future setSelectedIndex(int index) async {
    selectedIndex.value = index;
    setTabIndex(index);
  }

  void setTabIndex(int index) {
    tabController.animateTo(index);
  }
}
