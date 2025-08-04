import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/mine/gold_model.dart';
import 'package:chigua_app/app/model/pay/recharge_request_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/dialog.dart';
import 'package:chigua_app/common/components/popup/dialog/future_loading_dialog.dart';
import 'package:chigua_app/common/popups/select_pay_type_bottom_sheet.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:get/get.dart';

class TabWalletPageController extends GetxController {
  final userService = Get.find<UserService>();
  RxList<GoldModel> list = <GoldModel>[].obs;
  Rx<GoldModel> currentGold = GoldModel().obs;

  @override
  void onInit() {
    super.onInit();
    getVipCards();
  }

  getVipCards() async {
    try {
      final response = await Api.getGoldCards();
      if (response.isNotEmpty) {
        list.assignAll(response);
        currentGold.value = list.first;
      }
    } catch (e) {
      logger.e(e);
    }
  }

  onTapBuy() async {
    final gold = currentGold.value;

    if (gold.types == null || gold.types!.isEmpty) {
      showToast("暂无可用支付方式");
      return;
    }
    await DefaultSelectPayTypeBottomSheet(
      amount: gold.price!,
      payTypes: gold.types ?? [],
      autoBackOnPay: true,
      onPay: (selectedPayType) async {
        final req = RechargeRequestModel.gold(
          money: '${gold.price}',
          payType: selectedPayType,
          goldId: gold.goldId!,
        );
        final future = submitAndJumpPayUrl(req);
        await FutureLoadingDialog(future).show();
      },
    ).show();
    userService.updateAll();
    getVipCards();
  }
}
