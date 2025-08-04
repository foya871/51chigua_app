import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';

import '../../../../common/components/popup/dialog/future_loading_dialog.dart';
import '../../../../common/utils/ad_jump.dart';
import '../../../../common/utils/consts.dart';
import '../../../api/api.dart';
import '../../../model/check_in/check_in_models.dart';
import '../../../services/user_service.dart';
import '../common/popup/shi_pin_check_in_reward_dialog.dart';

class MeiRiFuLiController extends GetxController {
  static const maxHbCount = 2; //最大红包次数

  final checkInInfo = UserCheckInResp.empty().obs;
  String? bizLink;

  int get hongBaoMaxNum {
    final userService = Get.find<UserService>();
    return userService.isVIP
        ? Consts.checkInHongBaoVipMaxNum
        : Consts.checkInHongBaoMaxNum;
  }

  Future<IndicatorResult> onRefresh() async {
    _fetchBusinessInfo();
    final resp = await Api.fetchCheckInInfo();
    if (resp == null) {
      return IndicatorResult.fail;
    }
    checkInInfo.value = resp;
    return IndicatorResult.success;
  }

  Future _fetchBusinessInfo() async {
    final resp = await Api.getBusinessInfo();
    if (resp == null) return;
    bizLink = resp.link;
  }

  void onReceiveHongBao() async {
    final future = Api.receiveCheckInHongBao();
    final resp = await FutureLoadingDialog(future).show();
    if (resp == null) return;
    checkInInfo.update((v) {
      v?.remainHbNum = resp.remainHbNum;
    });
    ShiPinCheckInRewardDialog(resp.prizeName).show();
  }

  void onDoCheckIn() async {
    final future = Api.doCheckIn();
    final resp = await FutureLoadingDialog(future).show();
    if (resp == null) return;
    checkInInfo.update((v) {
      v?.checkinCount++;
      v?.todayReward = resp;
    });
    ShiPinCheckInRewardDialog(resp.prizeName).show();
  }

  void onTapBizInfo() {
    if (bizLink == null || bizLink!.isEmpty) return;
    jumpExternalAddress(bizLink!, null);
  }
}
