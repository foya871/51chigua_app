import 'package:chigua_app/app/pages/shi_pin/common/popup/shi_pin_check_in_reward_dialog.dart';
import 'package:chinese_number/chinese_number.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../common/assets/styles.dart';
import '../../../../../common/components/easy_button.dart';
import '../../../../../common/components/popup/dialog/future_loading_dialog.dart';
import '../../../../../common/utils/enum.dart';
import '../../../../api/api.dart';
import '../../../../model/check_in/check_in_models.dart';
import '../../../../routes/routes.dart';

class ShiPinInviteRewardCell extends StatefulWidget {
  final CheckInRewardModel model;

  const ShiPinInviteRewardCell(this.model, {super.key});
  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<ShiPinInviteRewardCell> {
  void onTapReceive() async {
    final future = Api.receiveCheckInReward(rewardId: widget.model.id);
    final resp = await FutureLoadingDialog(future).show();
    if (resp != true) return;
    ShiPinCheckInRewardDialog(widget.model.prizeName).show();
    if (!mounted) return;
    setState(() {
      widget.model.status = CheckInRewardStatusEnum.received;
    });
  }

  @override
  Widget build(BuildContext context) {
    final model = widget.model;
    String btnText = '';
    Color? btnColor;
    Color? btnTextColor = Styles.color.whiteText;
    Color? btnBorderColor;
    VoidCallback? onTap;
    if (model.status == CheckInRewardStatusEnum.notGranted) {
      btnText = '去分享';
      btnColor = const Color(0xff2985ff);
      onTap = () => Get.toNamed(Routes.mine_earn_by_sharing);
    } else if (model.status == CheckInRewardStatusEnum.granted) {
      btnText = '领取';
      btnColor = const Color(0xfffc4f51);
      onTap = onTapReceive;
    } else if (model.status == CheckInRewardStatusEnum.received) {
      btnText = '已领取';
      btnBorderColor = const Color(0xff8a8a8a);
      btnTextColor = btnBorderColor;
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              '邀请${model.needNum.toSimplifiedChineseNumber()}个好友',
              style: TextStyle(
                color: Styles.color.blackText,
                fontSize: Styles.fontSize.sm,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 5.w),
            Text(
              model.prizeName,
              style: TextStyle(
                color: const Color(0xffdf873c),
                fontSize: Styles.fontSize.s,
              ),
            ),
          ],
        ),
        EasyButton(
          btnText,
          height: 22.w,
          width: 64.w,
          borderRadius: Styles.borderRadius.xl,
          borderColor: btnBorderColor,
          backgroundColor: btnColor,
          textStyle: TextStyle(
            fontSize: Styles.fontSize.xs,
            color: btnTextColor,
          ),
          onTap: onTap,
        )
      ],
    );
  }
}
