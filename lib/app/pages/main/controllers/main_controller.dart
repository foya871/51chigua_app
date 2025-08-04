/*
 * @Author: wangdazhuang
 * @Date: 2024-09-12 10:13:12
 * @LastEditTime: 2025-07-28 17:29:15
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/main/controllers/main_controller.dart
 */
import 'package:chigua_app/app/pages/mine/mine_page_controller.dart';
import 'package:chigua_app/app/pages/video_list_play_current/play_center_dispatch.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../../common/components/announcement/announcement.dart';

class MainController extends GetxController {
  static const fuLiIndex = 0;
  static const shiPinIndex = 1;
  static const chiGuaIndex = 2;
  static const findIndex = 3;
  static const AiIndex = 4;
  static const mineIndex = 5;

  final currentIndex = 0.obs;
  final showTip = false.obs;
  var aiSelected = false;
  void _pauseCurrentPlayer() {
    final dispatcher = Get.find<PlayCenterDispatch>();
    dispatcher.resetPlayer();
  }

  void changeToDiscover() => changeMainTabIndex(chiGuaIndex);

  void changeMainTabIndex(int i) {
    showTip.value = false;
    if (i != currentIndex.value) {
      if (kIsWeb) {
        if (i != MainController.AiIndex) {
          currentIndex.value = i;
          aiSelected = false;
        } else {
          if (aiSelected) {
          } else {
            jump2Ai();
          }
        }
      } else {
        currentIndex.value = i;
      }
      _pauseCurrentPlayer();
      //每次点击的时候检测一哈是否是没绑定账号的VIP用户
      if (i == 5) {
        final vc = Get.find<MinePageController>();
        vc.verifyVipAcc();
      }
      Get.find<UserService>().updateAll();
    }
  }

  void changeTipState(bool state) {
    showTip.value = state;
  }

  @override
  void onInit() {
    showAllEntranceAds();
    Get.find<UserService>().getOnlineService();
    Get.find<UserService>().updateAll();
    super.onInit();
  }
}
