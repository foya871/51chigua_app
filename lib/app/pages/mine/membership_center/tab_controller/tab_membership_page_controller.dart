import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/mine/vip_card_model.dart';
import 'package:chigua_app/app/model/pay/recharge_request_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/dialog.dart';
import 'package:chigua_app/common/components/popup/dialog/future_loading_dialog.dart';
import 'package:chigua_app/common/popups/select_pay_type_bottom_sheet.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:chigua_app/common/utils/timer_utils.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';

class TabMembershipPageController extends GetxController {
  final userService = Get.find<UserService>();
  RxList<VipCardModel> list = <VipCardModel>[].obs;
  RxList<String> countdowns = <String>[].obs;

  Rx<VipCardModel> currentVipCardModel = VipCardModel().obs;
  RxList<RightsDesc> currentRightsDesc = <RightsDesc>[].obs;
  var currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    getVipCards();
  }

  getVipCards() async {
    try {
      final response = await Api.getVipCards();
      if (response.isNotEmpty) {
        list.assignAll(response);
        countdowns.assignAll(List<String>.filled(list.length, ""));
        currentVipCardModel.value = list.first;
        currentRightsDesc.value = list.first.rightsDesc ?? [];
        currentIndex.value = 0;
        startTimer();
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  startTimer() {
    for (int i = 0; i < list.length; i++) {
      var item = list[i];
      var expiredTimeInSeconds = (item.expiredTime ?? 0) / 1000; // 将毫秒转换为秒

      if (expiredTimeInSeconds <= 0) continue;

      TimerUtils.instance.startTimer(
        taskId: "membership_vip_$i",
        intervalSeconds: 1,
        totalSeconds: expiredTimeInSeconds.toInt(),
        startImmediately: true,
        isCountdown: true,
        resetIfExists: true,
        onTimerTick: (elapsedSeconds) {
          String formattedTime = Utils.formatDuration(elapsedSeconds * 1000);
          countdowns[i] = formattedTime;
        },
        onTimerFinish: () {
          countdowns[i] = "";
          getVipCards();
        },
      );
    }
  }

  String getCardType(int cardType) {
    if (cardType == 3) {
      return AppImagePath.mine_card_weekly_bg;
    }
    if (cardType == 4) {
      return AppImagePath.mine_card_month_bg;
    }
    if (cardType == 5) {
      return AppImagePath.mine_card_gold_weekly_bg;
    }
    if (cardType == 6) {
      return AppImagePath.mine_card_lifetime_bg;
    }
    if (cardType == 7) {
      return AppImagePath.mine_card_universal_bg;
    }
    return AppImagePath.mine_member_card_bg;
  }

  Future<void> onTapBuy() async {
    final card = currentVipCardModel.value;
    if (card.types == null || card.types!.isEmpty) {
      showToast("暂无可用支付方式");
      return;
    }
    await DefaultSelectPayTypeBottomSheet(
      amount: card.disPrice!,
      payTypes: card.types ?? [],
      autoBackOnPay: true,
      onPay: (selectedPayType) async {
        final req = RechargeRequestModel.vip(
          money: '${card.disPrice}',
          payType: selectedPayType,
          cardId: card.cardId!,
        );
        final future = submitAndJumpPayUrl(req);
        await FutureLoadingDialog(future).show();
      },
    ).show();
    userService.updateAll();
  }

  @override
  void dispose() {
    TimerUtils.instance.cancelAllTimers();
    super.dispose();
  }
}
