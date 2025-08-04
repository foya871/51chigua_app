import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/mine/my_subscribe_model.dart';
import 'package:chigua_app/app/model/mine/subscribe_config_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/dialog.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/common_image_title_model.dart';
import 'package:chigua_app/app/model/mine/official_community_model.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_page_counter.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SubscriptionsRenewalViewController extends GetxController {
  final userService = Get.find<UserService>();

  Rx<SubscribeConfigModel> subscribeConfig = SubscribeConfigModel().obs;
  var selectedSubscriptionType = 1.obs;
  var isCanClick = false.obs;

  @override
  void onInit() {
    super.onInit();
    getSubscribeConfig();
  }

  ///订阅配置
  getSubscribeConfig() async {
    try {
      final response =
          await Api.getSubscribeConfig(userId: userService.user.userId ?? 0);
      if (response != null) {
        subscribeConfig.value = response;
        getIsClick();
      }
    } catch (e) {
      logger.e(e);
    }
  }

  String getSubscribeVoucherHint() {
    int type = selectedSubscriptionType.value;
    if (type == 1) {
      return "当前剩余可用${userService.assets.gold}金币 月卡订阅券${userService.user.subscribesMonthNum ?? 0}张";
    }
    if (type == 2) {
      return "当前剩余可用${userService.assets.gold}金币 季卡订阅券${userService.user.subscribesQuarterNum ?? 0}张";
    }
    if (type == 3) {
      return "当前剩余可用${userService.assets.gold}金币 年卡订阅券${userService.user.subscribesYearNum ?? 0}张";
    }

    return "";
  }

  getIsClick() {
    final userGold = userService.assets.gold ?? 0;
    isCanClick.value = false;
    // 月卡
    if ((selectedSubscriptionType.value == 1 &&
            userGold >= (subscribeConfig.value.monthTicketPrice ?? 0)) ||
        (selectedSubscriptionType.value == 1 &&
            (userService.user.subscribesMonthNum ?? 0) > 0)) {
      isCanClick.value = true;
    }
    // 季卡
    if ((selectedSubscriptionType.value == 2 &&
            userGold >= (subscribeConfig.value.seasonTicketPrice ?? 0)) ||
        (selectedSubscriptionType.value == 2 &&
            (userService.user.subscribesQuarterNum ?? 0) > 0)) {
      isCanClick.value = true;
    }
    // 年卡
    if ((selectedSubscriptionType.value == 3 &&
            userGold >= (subscribeConfig.value.yearTicketPrice ?? 0)) ||
        (selectedSubscriptionType.value == 3 &&
            (userService.user.subscribesYearNum ?? 0) > 0)) {
      isCanClick.value = true;
    }
  }

  Future<bool> startSubscribe(int userId) async {
    try {
      final response = await Api.startSubscribe(
          type: selectedSubscriptionType.value, userId: userId);
      if (response) {
        userService.updateAll();
        showToast("订阅成功");
      }
      Get.back();
      return response;
    } catch (e) {
      logger.e(e);
      Get.back();
      return false;
    }
  }
}
