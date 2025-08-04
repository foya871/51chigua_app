import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../../common/assets/styles.dart';
import '../../../../../common/components/popup/dialog/future_loading_dialog.dart';
import '../../../../../common/utils/enum.dart';
import '../../../../../common/utils/extension.dart';
import '../../../../api/api.dart';
import '../../../../model/check_in/check_in_models.dart';
import '../popup/shi_pin_check_in_reward_dialog.dart';

class ShiPinCheckInRewardCell extends StatefulWidget {
  final CheckInRewardModel model;

  const ShiPinCheckInRewardCell(this.model, {super.key});
  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<ShiPinCheckInRewardCell> {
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
    Color? bgColor;
    Color? textColor;
    Color? btnTextColor;
    String btnBg = '';
    String btnText = '';
    VoidCallback? onTap;
    if (model.status == CheckInRewardStatusEnum.received) {
      bgColor = const Color(0xffefefef);
      textColor = Styles.color.greyBlackText;
      btnTextColor = Styles.color.whiteText;
      btnBg = AppImagePath.shi_pin_check_in_reward_received_btn_bg;
      btnText = '已领取';
    } else if (model.status == CheckInRewardStatusEnum.granted) {
      bgColor = const Color(0xffffd8d8);
      textColor = const Color(0xffd65f60);
      btnTextColor = Styles.color.whiteText;
      btnBg = AppImagePath.shi_pin_check_in_reward_granted_btn_bg;
      btnText = '领取';
      onTap = onTapReceive;
    } else if (model.status == CheckInRewardStatusEnum.notGranted) {
      bgColor = const Color(0xfffff4f4);
      textColor = const Color(0xff58250c);
      btnTextColor = const Color(0xff844501);
      btnBg = AppImagePath.shi_pin_check_in_reward_not_granted_btn_bg;
      btnText = '待领取';
    } else {
      btnBg = AppImagePath.shi_pin_check_in_reward_received_btn_bg;
    }
    return Container(
      width: 108.w,
      height: 102.w,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: Styles.borderRadius.m,
      ),
      padding: EdgeInsets.only(top: 15.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            model.prizeName,
            style: TextStyle(
              color: textColor,
              fontSize: Styles.fontSize.m,
            ),
          ),
          Text(
            '${model.needNum}天福利',
            style: TextStyle(
              color: textColor,
              fontSize: Styles.fontSize.s,
            ),
          ),
          Container(
            height: 30.w,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(btnBg), fit: BoxFit.fitWidth),
            ),
            alignment: Alignment.center,
            child: Text(
              btnText,
              style: TextStyle(color: btnTextColor),
            ),
          )
        ],
      ),
    ).onTap(onTap);
  }
}
