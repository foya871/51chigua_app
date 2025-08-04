import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/mine/cards_pack_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/dialog.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

class TabCardPackPageController extends GetxController {
  final userService = Get.find<UserService>();
  RxList<CardsPackModel> movieTickets = <CardsPackModel>[].obs; //观影券
  RxList<CardsPackModel> gameCoupons = <CardsPackModel>[].obs; //游戏券
  RxList<CardsPackModel> subscriptionCoupon = <CardsPackModel>[].obs; //订阅券
  RxList<CardsPackModel> hookupCoupon = <CardsPackModel>[].obs; //约炮券

  @override
  void onInit() {
    super.onInit();
    getCardCoupons();
  }

  getCardCoupons() async {
    try {
      movieTickets.clear();
      gameCoupons.clear();
      subscriptionCoupon.clear();
      hookupCoupon.clear();
      final response = await Api.getCardCoupons();
      if (response.isNotEmpty) {
        for (var item in response) {
          if (item.type == 1) {
            movieTickets.add(item);
          }
          if (item.type == 2) {
            gameCoupons.add(item);
          }
          if (item.type == 3) {
            subscriptionCoupon.add(item);
          }
          if (item.type == 4) {
            hookupCoupon.add(item);
          }
        }
      }
    } catch (e) {
      logger.e(e);
    }
  }

  cardCoupons(int couponsId) async {
    try {
      SmartDialog.showLoading(msg: "加载中...");
      final response = await Api.cardCoupons(couponsId: couponsId);
      if (response) {
        showToast("购买成功");
        userService.updateAll();
      }
      SmartDialog.dismiss();
    } catch (e) {
      showToast("购买失败");
      logger.e(e);
    }
  }
}
