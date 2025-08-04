import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MessageCenterPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final TabController tabController =
      TabController(length: tabs.length, vsync: this, initialIndex: 0);

  final List<Tab> tabs = const [
    Tab(text: '全部'),
    Tab(text: '联系官方'),
    Tab(text: '订阅'),
    Tab(text: '评论'),
    Tab(text: '粉丝'),
  ];

  @override
  void onClose() {
    tabController.dispose(); // 关闭控制器
    super.onClose();
  }
}
