import 'package:chigua_app/app/model/mine/user_challenge_task_model.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_controller/cashback_challenge_page_controller.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/app_bar/app_bar_view.dart';
import 'package:chigua_app/common/components/app_bg_image_button_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CashbackChallengePage extends GetView<CashbackChallengePageController> {
  const CashbackChallengePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: AppBarView(
        titleText: "返现挑战",
        actions: [
          TextButton(
            onPressed: () => controller.onClick("查看规则"),
            child: TextView(
              "查看规则",
              textSize: 16.w,
              textColor: COLOR.color_333333,
            ),
          )
        ],
      ),
      body: _bodyView(),
    );
  }

  _bodyView() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.all(16.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            //剩余次数
            _buildFrequencyView(),
            SizedBox(height: 16.w),
            //是否开启挑战
            _buildChallengeView(),
          ],
        ),
      ),
    );
  }

  _buildFrequencyView() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 12.w),
                TextView(
                  "当前剩余挑战次数",
                  textSize: 16.w,
                  textColor: COLOR.color_333333,
                ),
                SizedBox(height: 10.w),
                Obx(
                  () => TextView(
                    '${controller.userChallengeInfo.value.challengeNum ?? 0}',
                    textSize: 24.w,
                    textColor: COLOR.color_333333,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 13.w),
              ],
            ),
          ),
          Container(
            height: 60.w,
            width: 1.w,
            color: COLOR.color_999999,
          ),
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 12.w),
                TextView(
                  "剩余补签次数",
                  textSize: 16.w,
                  textColor: COLOR.color_333333,
                ),
                SizedBox(height: 10.w),
                Obx(
                  () => TextView(
                    '${controller.userChallengeInfo.value.signInNum ?? 0}',
                    textSize: 24.w,
                    textColor: COLOR.color_333333,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 13.w),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeView() {
    return Obx(
      () => controller.userChallengeInfo.value.isStart == true
          ? _buildChallengeTaskView()
          : _buildChallengeLockedView(),
    );
  }

  ///未开启挑战view
  Widget _buildChallengeLockedView() {
    return Column(
      children: [
        AppBgImageButtonView(
          width: double.infinity,
          height: 50.w,
          imageBg: AppImagePath.mine_button_bg,
          fit: BoxFit.cover,
          borderRadius: BorderRadius.circular(25.w),
          text: "消耗一次挑战机会立即开始",
          textColor: COLOR.white,
          textSize: 17.w,
        ).onTap(() => controller.onClick("开始挑战")),
        SizedBox(height: 16.w),
        Container(
          width: double.infinity,
          height: 430.w,
          decoration: BoxDecoration(
            color: COLOR.white,
            borderRadius: BorderRadius.circular(8.w),
          ),
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                "挑战进度：0/90",
                textSize: 14.w,
                textColor: COLOR.black,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.start,
              ),
              Expanded(
                child: Center(
                  child: TextView(
                    "当前暂未开启挑战哦",
                    textSize: 14.w,
                    textColor: COLOR.color_666666,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  ///开启挑战了，挑战任务
  Widget _buildChallengeTaskView() {
    return Container(
      width: double.infinity,
      // height: 430.w,
      decoration: BoxDecoration(
        color: COLOR.color_FEF2E0,
        borderRadius: BorderRadius.circular(8.w),
      ),
      padding: EdgeInsets.all(10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextView(
            "今日挑战",
            textSize: 14.w,
            textColor: COLOR.color_974F02,
            fontWeight: FontWeight.w600,
          ),
          _todayChallengeTaskView(),
          SizedBox(
            width: double.infinity,
            child: Obx(
              () => TextView(
                "挑战进度：${controller.userChallengeTask.value.progressNum ?? 0}/90",
                textSize: 14.w,
                textColor: COLOR.black,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.start,
              ),
            ),
          ),
          SizedBox(height: 10.w),
          Obx(
            () => ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.challengeTaskRecords.length,
              itemBuilder: (BuildContext context, int index) {
                return _itemChallengeTaskView(
                    controller.challengeTaskRecords[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  _todayChallengeTaskView() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: BorderRadius.circular(8.w),
      ),
      margin: EdgeInsets.symmetric(vertical: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 36.w),
          Obx(
            () => TextView(
              controller.getTaskType(
                  controller.userChallengeTask.value.challengeType ?? 0),
              textSize: 14.w,
              textColor: COLOR.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 36.w),
          Obx(
            () => AppBgImageButtonView(
              width: 190.w,
              height: 35.w,
              imageBg:
                  controller.userChallengeTask.value.isBeforeChallenge == true
                      ? AppImagePath.mine_button_unclick_bg
                      : controller.userChallengeTask.value.todayStatus == 1
                          ? AppImagePath.mine_button_bg
                          : AppImagePath.mine_button_finish_bg,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(30.w),
              text: controller.userChallengeTask.value.isBeforeChallenge == true
                  ? "请完成上一条任务开始进行挑战"
                  : controller.userChallengeTask.value.todayStatus == 1
                      ? "去完成"
                      : "已完成",
              textColor: controller.userChallengeTask.value.todayStatus == 1
                  ? COLOR.white
                  : COLOR.color_58250C,
              textSize: 17.w,
            ).onTap(() => controller.onClick("去完成")),
          ),
          SizedBox(height: 12.w),
        ],
      ),
    );
  }

  _itemChallengeTaskView(RecordList record) {
    return Container(
      height: 54.w,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16.w),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            record.status == 2
                ? AppImagePath.mine_challenge_normal
                : AppImagePath.mine_challenge_checked,
          ),
          fit: BoxFit.fill,
        ),
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: Row(
        children: [
          SizedBox(width: 16.w),
          Expanded(
            child: TextView(
              "${record.updatedAt?.substring(0, 10)} ${record.status == 2 ? controller.getTaskType(record.challengeType ?? 0) : "挑战"}",
              textSize: 16.w,
              textColor: COLOR.color_D65F60,
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.start,
            ),
          ),
          InkWell(
            onTap: () {
              controller.supplementSignIn(record);
            },
            child: _itemStatusView(
              controller.getChallengeStatus(
                  record.status ?? 0, record.updatedAt ?? ""),
            ),
          ),
          SizedBox(width: 16.w),
        ],
      ),
    );
  }

  _itemStatusView(int status) {
    if (status == 5) {
      return Container(
        width: 116.w,
        height: 32.w,
        alignment: Alignment.center,
        child: TextView(
          "已完成",
          textSize: 16.w,
          textColor: COLOR.color_58250C,
          fontWeight: FontWeight.w600,
        ),
      );
    }
    if (status == 3) {
      return Container(
        width: 116.w,
        height: 32.w,
        alignment: Alignment.center,
        child: TextView(
          "补签成功",
          textSize: 16.w,
          textColor: COLOR.color_D65F60,
          fontWeight: FontWeight.w600,
        ),
      );
    }
    if (status == 4) {
      return Container(
        width: 116.w,
        height: 32.w,
        alignment: Alignment.center,
        child: TextView(
          "已补签",
          textSize: 16.w,
          textColor: COLOR.color_58250C,
          fontWeight: FontWeight.w600,
        ),
      );
    }
    if (status == 2) {
      return InkWell(
        child: Container(
          width: 116.w,
          height: 32.w,
          decoration: BoxDecoration(
            color: COLOR.white,
            borderRadius: BorderRadius.circular(16.w),
          ),
          alignment: Alignment.center,
          child: TextView(
            "立即补签",
            textSize: 16.w,
            textColor: COLOR.color_D65F60,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }
    if (status == 1) {
      return InkWell(
        child: Container(
          width: 116.w,
          height: 32.w,
          decoration: BoxDecoration(
            color: COLOR.white,
            borderRadius: BorderRadius.circular(16.w),
          ),
          alignment: Alignment.center,
          child: TextView(
            "3金币补签",
            textSize: 16.w,
            textColor: COLOR.color_D65F60,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }
  }
}
