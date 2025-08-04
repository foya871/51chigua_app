import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoritesHistoryPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var title = '我的喜欢'.obs;
  final String getParameters = Get.parameters['title'] ?? "我的喜欢";
  late final TabController tabController;

  final List<Tab> tabs = const [
    Tab(text: '视频'),
    Tab(text: '吃瓜'),
    Tab(text: '动态'),
    Tab(text: '漫画'),
  ];

  @override
  void onInit() {
    title.value = getParameters;
    super.onInit();
    tabController =
        TabController(length: tabs.length, vsync: this, initialIndex: 0);
    initDatas();
  }

  void initDatas() async {
    // 可以在这里加载数据
    initViewData();
  }

  void initViewData() async {
    // 初始化视图数据，可以在这里进行一些数据的加载
  }

  @override
  void onClose() {
    tabController.dispose(); // 关闭控制器
    super.onClose();
  }
}
