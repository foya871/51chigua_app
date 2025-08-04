import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/mine/challenge_completion_notice_model.dart';
import 'package:chigua_app/app/model/mine/zero_purchase_model.dart';
import 'package:chigua_app/app/model/pay/recharge_request_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/dialog.dart';
import 'package:chigua_app/common/components/popup/dialog/future_loading_dialog.dart';
import 'package:chigua_app/common/popups/select_pay_type_bottom_sheet.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:get/get.dart';

class TabZeroCostPurchasePageController extends GetxController {
  final userService = Get.find<UserService>();
  Rx<ChallengeCompletionNoticeModel> completedsUser =
      ChallengeCompletionNoticeModel().obs;
  RxList<RecordList> completedsUserlist = <RecordList>[].obs;

  RxList<ZeroPurchaseModel> list = <ZeroPurchaseModel>[].obs;
  Rx<ZeroPurchaseModel> currentPurchase = ZeroPurchaseModel().obs;

  var isCanChallenge = false.obs;

  @override
  void onInit() {
    super.onInit();
    getUserChallenge();
    getUserCompleteds();
    getZeroPurchase();
  }

  getUserChallenge() async {
    try {
      final response = await Api.getUserChallenge();
      if (response != null) {
        if (response.isStart == true) {
          isCanChallenge.value = true;
        } else {
          if ((response.challengeNum ?? 0) > 0) {
            isCanChallenge.value = true;
          } else {
            isCanChallenge.value = false;
          }
        }
      }
    } catch (e) {
      logger.e(e);
    }
  }

  ///获取已经完成的用户--跑马灯效果
  getUserCompleteds() async {
    try {
      final response = await Api.getUserCompleteds();
      if (response != null) {
        completedsUser.value = response;
        completedsUserlist.addAll(response.recordList ?? []);
      }
    } catch (e) {
      logger.e(e);
    }
  }

  getZeroPurchase() async {
    try {
      final response = await Api.getZeroPurchase();
      if (response.isNotEmpty) {
        list.assignAll(response);
        currentPurchase.value = list.first;
      }
    } catch (e) {
      logger.e(e);
    }
  }

  startBuy() async {
    final purchase = currentPurchase.value;

    if (purchase.types == null || purchase.types!.isEmpty) {
      showToast("暂无可用支付方式");
      return;
    }
    await DefaultSelectPayTypeBottomSheet(
      amount: purchase.price!,
      payTypes: purchase.types ?? [],
      autoBackOnPay: true,
      onPay: (selectedPayType) async {
        final req = RechargeRequestModel.purchase(
          money: '${purchase.price}',
          payType: selectedPayType,
          goodsId: purchase.goodsId!,
        );
        final future = submitAndJumpPayUrl(req);
        await FutureLoadingDialog(future).show();
      },
    ).show();
    userService.updateAll();
    getZeroPurchase();
  }
}
