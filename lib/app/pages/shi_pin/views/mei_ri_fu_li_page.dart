import 'package:collection/collection.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../common/assets/styles.dart';
import '../../../../common/components/circle_image.dart';
import '../../../../common/utils/ad_jump.dart';
import '../../../../common/utils/extension.dart';
import '../../../routes/routes.dart';
import '../../../routes/routes_parameters_jump.dart';
import '../../../services/user_service.dart';
import '../common/base/shi_pin_check_in_reward_cell.dart';
import '../common/base/shi_pin_invite_reward_cell.dart';
import '../controllers/mei_ri_fu_li_controller.dart';

class MeiRiFuLiPage extends GetView<MeiRiFuLiController> {
  const MeiRiFuLiPage({super.key});

  AppBar _buildAppBar() => AppBar(
        title: const Text('每日福利'),
        backgroundColor: Styles.color.transparent,
      );

  Widget _buildProfileRow() {
    final userService = Get.find<UserService>();
    return Container(
      height: 84.w,
      color: const Color(0xff313233),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Obx(() => CircleImage.network(userService.user.logo, size: 47.w)),
          Text(
            '开通会员享受超多惊喜福利',
            style: TextStyle(
              color: const Color(0xffd3d3d3),
              fontSize: Styles.fontSize.sm,
            ),
          ),
          Image.asset(
            AppImagePath.shi_pin_qu_kai_tong,
            width: 84.w,
            height: 22.w,
          ).onTap(() => Get.toMembershipCenterVip())
        ],
      ),
    );
  }

  Widget _buildHongBaoTitleRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        const SizedBox.shrink(),
        Text(
          '每日红包领不停',
          style: TextStyle(
            fontSize: Styles.fontSize.sm,
            color: const Color(0xff974f02),
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(width: 53.w),
        Text(
          '红包规则?',
          style: TextStyle(
            fontSize: Styles.fontSize.sm,
            color: const Color(0xff974f02),
          ),
        ).onTap(() => Get.toNamed(Routes.meiRiFuLiRule)),
      ],
    );
  }

  Widget _buidHongBaoImageRow() {
    return Obx(
      () {
        const showHongBaoNum = 4;
        final children = <Widget>[];
        final remainHbNum = controller.checkInInfo.value.remainHbNum;
        final receivedNum = controller.hongBaoMaxNum - remainHbNum;
        if (receivedNum > 0) {
          children.addAll(
            List.generate(
              receivedNum,
              (i) => Image.asset(
                AppImagePath.shi_pin_hong_bao_checked,
                width: 80.w,
                height: 102.w,
              ),
            ),
          );
        }
        if (remainHbNum > 0) {
          // 还有可以领取的次数，那么只显示已领取和可领取
          children.addAll(
            List.generate(
              showHongBaoNum - receivedNum,
              (i) => Image.asset(
                AppImagePath.shi_pin_hong_bao_enabled,
                width: 80.w,
                height: 102.w,
              ).onTap(() => controller.onReceiveHongBao()),
            ),
          );
        } else {
          // 没有可领取的，那么只显示已领取和不能领取
          children.addAll(
            List.generate(
              showHongBaoNum - receivedNum,
              (i) => Image.asset(
                AppImagePath.shi_pin_hong_bao_disabled,
                width: 80.w,
                height: 102.w,
              ),
            ),
          );
        }
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: children,
        );
      },
    );
  }

  Widget _buildHongBaoRemainCountRow() {
    return Obx(
      () => Text(
        '今日剩余领红包次数：${controller.checkInInfo.value.remainHbNum}',
        style: TextStyle(
          fontSize: Styles.fontSize.sm,
          color: const Color(0xff974f02),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildHongBaoBlock() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: Styles.borderRadius.s,
        gradient: Styles.gradient.meiRiFuLiRedPacketBg,
      ),
      child: Column(
        children: [
          SizedBox(height: 8.w),
          _buildHongBaoTitleRow().paddingHorizontal(12.w),
          SizedBox(height: 7.w),
          Container(
            height: 126.w,
            decoration: BoxDecoration(
              borderRadius: Styles.borderRadius.xs,
              color: Styles.color.whithBg,
            ),
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            child: _buidHongBaoImageRow(),
          ).marginHorizontal(6.w),
          SizedBox(height: 6.w),
          _buildHongBaoRemainCountRow(),
          SizedBox(height: 6.w),
        ],
      ),
    );
  }

  Widget _buildCheckInTitle() {
    return Text(
      '每日签到',
      style: TextStyle(
        fontSize: Styles.fontSize.sm,
        color: const Color(0xff974f02),
      ),
    );
  }

  Widget _buildCheckInDays() {
    return Container(
      width: double.infinity,
      height: 134.w,
      decoration: BoxDecoration(
        color: Styles.color.whithBg,
        borderRadius: Styles.borderRadius.m,
      ),
      padding: EdgeInsets.symmetric(vertical: 12.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '已连续签到',
            style: TextStyle(
              color: const Color(0xffdf873c),
              fontSize: Styles.fontSize.sm,
            ),
          ),
          Obx(() {
            final checkInCount = '${controller.checkInInfo.value.checkinCount}';
            return EasyRichText(
              '$checkInCount 天',
              defaultStyle: TextStyle(
                color: Styles.color.blackText,
                fontSize: Styles.fontSize.sm,
                fontWeight: FontWeight.bold,
              ),
              patternList: [
                EasyRichTextPattern(
                  targetString: checkInCount,
                  style: TextStyle(
                    color: Styles.color.blackText,
                    fontSize: Styles.fontSize.l36,
                    fontWeight: FontWeight.bold,
                  ),
                )
              ],
            );
          }),
          Obx(() {
            String btnText = '';
            VoidCallback? onTap;
            Decoration? decoration;
            Color? textColor;
            final todayReward = controller.checkInInfo.value.todayReward;
            if (todayReward == null || todayReward.isEmpty) {
              btnText = '今日签到可获得随机奖励';
              decoration = const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppImagePath.shi_pin_check_in_btn_bg),
                ),
              );
              onTap = () => controller.onDoCheckIn();
              textColor = const Color(0xff844501);
            } else {
              btnText = '已签到';
              decoration = BoxDecoration(
                color: const Color(0xffefefef),
                borderRadius: Styles.borderRadius.xl,
              );
              onTap = null;
              textColor = const Color(0xff8a8a8a);
            }
            return Container(
              width: 191.w,
              height: 30.w,
              decoration: decoration,
              alignment: Alignment.center,
              child: Text(
                btnText,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: Styles.fontSize.s,
                ),
              ),
            ).onTap(onTap);
          })
        ],
      ),
    );
  }

  Widget _buildCheckInRewardTitle() {
    return Text(
      '连续签到福利',
      style: TextStyle(
        fontSize: Styles.fontSize.sm,
        color: Styles.color.blackText,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildCheckInRewards() {
    return Obx(() {
      final rewards = controller.checkInInfo.value.checkinRewardList;
      final rows = rewards.slices(3).map((s) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children:
              s.map((e) => ShiPinCheckInRewardCell(e)).toList().joinWidth(10.w),
        );
      }).toList();
      return Column(children: rows.joinHeight(8.w));
    });
  }

  Widget _buildCheckInBlock() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xfffef2e0),
        borderRadius: Styles.borderRadius.m,
      ),
      child: Column(
        children: [
          SizedBox(height: 8.w),
          _buildCheckInTitle(),
          SizedBox(height: 7.w),
          _buildCheckInDays().marginHorizontal(6.w),
          SizedBox(height: 13.w),
          Align(
            alignment: Alignment.centerLeft,
            child: _buildCheckInRewardTitle(),
          ).marginHorizontal(12.w),
          SizedBox(height: 10.w),
          _buildCheckInRewards().marginHorizontal(12.w),
        ],
      ),
    );
  }

  Widget _buildInviteTitle() {
    return Text(
      '邀请福利',
      style: TextStyle(
        fontSize: Styles.fontSize.sm,
        color: const Color(0xff974f02),
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildInviteRewards() {
    return Obx(() {
      final rewards = controller.checkInInfo.value.inviteRewardList;
      final rows = rewards.map((e) => ShiPinInviteRewardCell(e)).toList();
      return Column(children: rows.joinHeight(12.w));
    });
  }

  Widget _buildInviteTips1() {
    return Row(
      children: [
        Text(
          '温馨提示：',
          style: TextStyle(
            color: const Color(0xffff0201),
            fontSize: Styles.fontSize.sm,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          '需注册登陆完成才算完成邀请',
          style: TextStyle(
            color: const Color(0xff999999),
            fontSize: Styles.fontSize.sm,
          ),
        ),
      ],
    );
  }

  Widget _buildInviteTips2() {
    final styleGray = TextStyle(
      color: const Color(0xff999999),
      fontSize: Styles.fontSize.sm,
    );
    final styleRed = TextStyle(
      color: const Color(0xffff2f2e),
      fontSize: Styles.fontSize.sm,
    );
    return Row(
      children: [
        Text('有推广渠道可直接联系', style: styleGray),
        Text('在线客服', style: styleRed).onTap(() => kOnLineService()),
        Text('或', style: styleGray),
        Text('官方纸飞机', style: styleRed).onTap(() => controller.onTapBizInfo()),
      ],
    );
  }

  Widget _buildInviteBlock() {
    return Container(
      decoration: BoxDecoration(
        color: Styles.color.whithBg,
        borderRadius: Styles.borderRadius.m,
      ),
      child: Column(
        children: [
          SizedBox(height: 8.w),
          _buildInviteTitle(),
          SizedBox(height: 11.5.w),
          _buildInviteRewards().paddingHorizontal(12.w),
          SizedBox(height: 20.w),
          _buildInviteTips1(),
          SizedBox(height: 8.w),
          _buildInviteTips2(),
          SizedBox(height: 14.w),
          SizedBox(height: ScreenUtil().bottomBarHeight),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return CustomScrollView(
      slivers: [
        _buildProfileRow().sliver,
        SizedBox(height: 12.w).sliver,
        _buildHongBaoBlock().sliver,
        SizedBox(height: 8.w).sliver,
        _buildCheckInBlock().sliver,
        SizedBox(height: 8.w).sliver,
        _buildInviteBlock().sliver,
      ],
    ).baseMarginLtr;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 1.sh,
          width: 1.sw,
          decoration: BoxDecoration(gradient: Styles.gradient.meiRiFuLiBg),
        ),
        Scaffold(
          backgroundColor: Styles.color.transparent,
          appBar: _buildAppBar(),
          body: EasyRefresh(
            refreshOnStart: true,
            onRefresh: controller.onRefresh,
            child: _buildBody(),
          ),
        ),
      ],
    );
  }
}
