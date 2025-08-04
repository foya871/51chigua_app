import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LivePageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  RxList<AdInfoModel> ads = <AdInfoModel>[].obs;
  late TabController tabController;
  List<Tab> tabs = const [
    Tab(text: "推荐"),
    Tab(text: "大尺度"),
    Tab(text: "乌克兰"),
    Tab(text: "新主播"),
    Tab(text: "西班牙"),
    Tab(text: "日本"),
  ];

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    ads.value = AdUtils().getAdLoadInOrder(AdApiType.INSERT_ICON);

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }
}
