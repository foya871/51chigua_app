import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/mine/user_challenge_info_model.dart';
import 'package:chigua_app/app/model/mine/user_challenge_task_model.dart';
import 'package:chigua_app/app/pages/community/views/community_release_page.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/enum.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../main/controllers/main_controller.dart';

class CashbackChallengePageController extends GetxController {
  Rx<UserChallengeInfoModel> userChallengeInfo = UserChallengeInfoModel().obs;
  Rx<UserChallengeTaskModel> userChallengeTask = UserChallengeTaskModel().obs;
  RxList<RecordList> challengeTaskRecords = <RecordList>[].obs;
  final mainController = Get.find<MainController>();

  @override
  void onInit() {
    super.onInit();
    getUserChallenge();
  }

  getUserChallenge() async {
    try {
      final response = await Api.getUserChallenge();
      if (response != null) {
        userChallengeInfo.value = response;
        if (response.isStart == true) {
          getChallengeDetails();
        }
      }
    } catch (e) {
      logger.e(e);
    }
  }

  ///获取今日挑战详情
  getChallengeDetails() async {
    try {
      final response = await Api.getChallengeDetails();
      if (response != null) {
        userChallengeTask.value = response;
        challengeTaskRecords.value = response.recordList ?? [];
      }
    } catch (e) {
      logger.e(e);
    }
  }

  ///消耗一次，开始挑战
  consumeChallengeNum() async {
    try {
      await Api.consumeChallengeNum();
    } catch (e) {
      logger.e(e);
    }
  }

  ///补签
  supplementSignIn(
    RecordList record,
  ) async {
    try {
      SmartDialog.showLoading(msg: '加载中...');
      final status =
          getChallengeStatus(record.status ?? 0, record.updatedAt ?? "");
      if (status == 1 || status == 2) {
        //只有金币补签才会有价格
        int? price = status == 1 ? 3 : null;
        await Api.supplementSignIn(
          recordId: record.recordId ?? 0,
          type: status,
          price: price,
        );
        getChallengeDetails();
        SmartDialog.dismiss();
      }
    } catch (e) {
      logger.e(e);
    }
  }

  onClick(String title) {
    switch (title) {
      case '查看规则':
        Get.toNamed(Routes.mine_membership_center_rules_description);
        break;
      case '开始挑战':
        if ((userChallengeInfo.value.challengeNum ?? 0) > 0) {
          consumeChallengeNum();
        }
        break;
      case '去完成':
        if (userChallengeTask.value.isBeforeChallenge == false &&
            userChallengeTask.value.todayStatus == 1) {
          if (userChallengeTask.value.challengeType == 1) {
            //完成一次签到
            Get.toNamed(Routes.meiRiFuLi);
          } else if (userChallengeTask.value.challengeType == 4) {
            //发布一条任意动态
            Navigator.push(
              Get.context!,
              MaterialPageRoute(
                  builder: (context) => const CommunityReleasePage()),
            );
          } else {
            switch (userChallengeTask.value.challengeType) {
              case 2: //观看任意一条吃瓜文章
                Get.offHome();
                mainController.changeMainTabIndex(0);
                break;
              case 3: //观看任意一部视频
                Get.offHome();
                mainController.changeMainTabIndex(1);
                break;
              case 5: //观看任意一部金币视频
                Get.offHome();
                mainController.changeMainTabIndex(1);
                break;
              case 6: //收藏任意标签/话题/动态分类即可
                Get.offHome();
                mainController.changeMainTabIndex(2);
                break;
              case 7: //发布任意一条评论
                Get.offHome();
                mainController.changeMainTabIndex(1);
                break;
              case 8: //喜欢任意视频，吃瓜文章，社区动态即可
                Get.offHome();
                mainController.changeMainTabIndex(1);
                break;
            }
          }
        }
        break;
      default:
        break;
    }
  }

  int getChallengeStatus(int status, String date) {
    if (status == 1) {
      //未完成
      if ((userChallengeTask.value.signInNum ?? 0) > 0) {
        return 2; //补签次数
      } else {
        return 1;
      }
    } else if (status == 2) {
      //已完成
      return 5;
    } else if (status == 3) {
      //已补签
      if (Utils.dateAgoCh(date) == "今天") {
        return 3;
      } else {
        return 4;
      }
    } else {
      return 0;
    }
  }

  getTaskType(int challengeType) {
    String taskDesc = "";
    switch (challengeType) {
      case 1:
        taskDesc = "完成一次签到";
        break;
      case 2:
        taskDesc = "观看任意一条吃瓜文章";
        break;
      case 3:
        taskDesc = "观看任意一部视频";
        break;
      case 4:
        taskDesc = "发布一条任意动态";
        break;
      case 5:
        taskDesc = "观看任意一部金币视频";
        break;
      case 6:
        taskDesc = "收藏任意标签/话题/动态分类即可";
        break;
      case 7:
        taskDesc = "发布任意一条评论";
        break;
      case 8:
        taskDesc = "喜欢任意视频，吃瓜文章，社区动态即可";
        break;
      default:
        break;
    }
    return taskDesc;
  }
}
