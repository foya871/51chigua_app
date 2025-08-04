/*
 * @Author: wangdazhuang
 * @Date: 2024-11-05 18:00:24
 * @LastEditTime: 2024-11-08 09:38:22
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/main/controllers/home_tab_controller.dart
 */
import 'package:chigua_app/app/pages/video_list_play_current/play_center_dispatch.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../services/app_service.dart';

class ShiPinTabController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final TabController tabController;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  void _pauseCurrentPlayer() {
    // 切换tab的时候 暂停播放
    final playerDispatcher = Get.find<PlayCenterDispatch>();
    playerDispatcher.resetPlayer();
  }

  @override
  void onInit() {
    final appService = Get.find<AppService>();
    final tabLength = appService.shiPinTabs.length;
    tabController = TabController(
      length: tabLength,
      vsync: this,
      initialIndex: tabLength > 2 ? 1 : 0, // 默认第2个
    );
    tabController.addListener(() {
      _pauseCurrentPlayer();
    });
    super.onInit();
  }
}
