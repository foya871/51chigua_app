import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/common_image_title_model.dart';
import 'package:chigua_app/app/model/mine_advanced_features_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/utils/enum.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/dialog.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../common/components/common_permission_toast.dart';
import '../main/controllers/main_controller.dart';

class MinePageController extends GetxController {
  final userService = Get.find<UserService>();
  final mainController = Get.find<MainController>();

  List<CommonImageTitleModel> userInteractionsLists = [];
  List<MineAdvancedFeaturesModel> mineAdvancedFeaturesLists = [];
  var link = "".obs;
  var appUrl = "".obs;

  @override
  void onInit() {
    super.onInit();
    initDatas();
    getAppUrl();
  }

  ///每次初始化的时候 检测一次，防止付费用户丢失
  void verifyVipAcc() {
    final user = Get.find<UserService>().user;
    final acc = user.account ?? '';
    final isVip = Get.find<UserService>().isVIP;
    if (isVip && acc.isEmpty) {
      permissionToast(Get.context!,
          title: '温馨提示',
          desc: '检测到您还未注册绑定账号!',
          info: '请前往绑定!',
          oktitle: '确定',
          okAction: () => Get.toNamed(Routes.mine_register_login));
    }
  }

  void initDatas() {
    initViewData();
    getBusinessInfo();
  }

  initViewData() {
    userInteractionsLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_subscription, title: "订阅"));
    userInteractionsLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_favorites, title: "喜欢"));
    userInteractionsLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_purchases, title: "购买"));
    userInteractionsLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_history, title: "历史"));
    userInteractionsLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_card_pack, title: "卡包"));
    // mineAdvancedFeaturesLists.add(
    //   MineAdvancedFeaturesModel(
    //       imagePath: AppImagePath.mine_ai_face_changing,
    //       title: "Ai换脸",
    //       describe: "当前剩余次数：${userService.user.aiNum ?? 0}"),
    // );
    if (GetPlatform.isAndroid) {
      mineAdvancedFeaturesLists.add(MineAdvancedFeaturesModel(
          imagePath: AppImagePath.mine_change_icon,
          title: "更换图标",
          describe: "查看图标"));
    }
    mineAdvancedFeaturesLists.add(
      MineAdvancedFeaturesModel(
          imagePath: AppImagePath.mine_online_customer_service, title: "在线客服"),
    );
    mineAdvancedFeaturesLists.add(MineAdvancedFeaturesModel(
        imagePath: AppImagePath.mine_earn_by_sharing,
        title: "分享赚钱",
        describe: ""));
    if (!kIsWeb) {
      mineAdvancedFeaturesLists.add(MineAdvancedFeaturesModel(
          imagePath: AppImagePath.mine_download, title: "下载记录", describe: ""));
    }
    mineAdvancedFeaturesLists.add(MineAdvancedFeaturesModel(
        imagePath: AppImagePath.mine_premium_app, title: "精品应用", describe: ""));
    mineAdvancedFeaturesLists.add(MineAdvancedFeaturesModel(
        imagePath: AppImagePath.mine_join_group, title: "加群开车", describe: ""));
    mineAdvancedFeaturesLists.add(MineAdvancedFeaturesModel(
        imagePath: AppImagePath.mine_official_business,
        title: "官方商务",
        describe: ""));
  }

  onClick(String title) {
    switch (title) {
      case '消息中心':
        Get.toNamed(Routes.mine_message_center);
        break;
      case '设置':
        Get.toSettingPage(link: link.value);
        break;
      case '登陆':
        Get.toNamed(Routes.mine_register_login);
        break;
      case '动态':
        Get.toNamed(Routes.mine_dynamic);
        break;
      case '关注':
        Get.toFollowersOrFans(title: "我的关注");
        break;
      case '粉丝':
        Get.toFollowersOrFans(title: "我的粉丝");
        break;
      case '会员中心':
        Get.toMembershipCenter(tabIndex: 0);
        break;
      case '钱包':
        Get.toMembershipCenter(tabIndex: 1);
        break;
      case '订阅':
        Get.toNamed(Routes.mine_subscriptions);
        break;
      case '喜欢':
        Get.toFavoriteOrHistory(title: "我的喜欢");
        break;
      case '购买':
        Get.toNamed(Routes.mine_purchases);
        break;
      case '历史':
        Get.toFavoriteOrHistory(title: "历史记录");
        break;
      case '卡包':
        Get.toMembershipCenter(tabIndex: 3);
        break;
      case 'Ai换脸':
        jump2Ai();
        break;
      case '更换图标':
        Get.toNamed(Routes.mine_change_icon);
        break;
      case '在线客服':
        kOnLineService();
        break;
      case '分享赚钱':
        Get.toNamed(Routes.mine_earn_by_sharing);
        break;
      case '下载记录':
        Get.toNamed(Routes.mine_download_records);
        break;
      case '精品应用':
        if (appUrl.value.isEmpty) {
          showToast("暂无精品应用");
        } else {
          jumpExternalAddress(appUrl.value, null);
        }
        break;
      case '加群开车':
        Get.toNamed(Routes.mine_join_group);
        break;
      case '官方商务':
        if (link.value.isNotEmpty) {
          jumpExternalAddress(link.value, null);
        }
        break;
      default:
        break;
    }
  }

  getBusinessInfo() async {
    try {
      final response = await Api.getBusinessInfo();
      if (response != null) {
        link.value = response.link ?? "";
      }
    } catch (e) {
      logger.e(e);
    }
  }

  getAppUrl() async {
    try {
      final response = await Api.getRecommendH5Url();
      if (response.isNotEmpty) {
        appUrl.value = response;
      }
    } catch (e) {
      logger.e(e);
    }
  }
}
