import 'package:chigua_app/app/model/comic_detail_model/comic_detail_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/common_permission_toast.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../model/lives_model.dart';
import 'routes.dart';

///带参数跳转统一写这样
extension RoutesParametersJump on GetInterface {
  ///>>>>>>>>>>>>>>>>>>>>>>>>>>mine>>>>>>>>>>>>>

  ///跳转到 设置
  /// [link] 商务链接
  toSettingPage({required String link}) => toNamed(
        Routes.mine_settings,
        parameters: {
          'link': link,
        },
      );

  ///跳转到 关注 或者 粉丝
  /// [title] 我的关注 || 我的粉丝
  toFollowersOrFans({required String title}) => toNamed(
        Routes.mine_followers_fans,
        parameters: {
          'title': title,
        },
      );

  ///跳转到 会员中心
  /// [tabIndex] tabBar的 下标
  toMembershipCenter({required int tabIndex}) => toNamed(
        Routes.mine_membership_center,
        parameters: {
          'tabIndex': tabIndex.toString(),
        },
      );

  toMembershipCenterVip() => toMembershipCenter(tabIndex: 0);
  toMembershipCenterGold() => toMembershipCenter(tabIndex: 1);

  ///跳转到 我的喜欢 或者 历史记录
  /// [title] 我的喜欢 || 历史记录
  toFavoriteOrHistory({required String title}) => toNamed(
        Routes.mine_favorites_history,
        parameters: {
          'title': title,
        },
      );

  ///<<<<<<<<<<<<<<<<<<<<<<<<<<mine<<<<<<<<<<<<<
  ///

  toAdultGameListByCollection(
          {required int collectionId, required String title}) =>
      toNamed(
        Routes.adultGameListByCollection,
        parameters: {
          'collectionId': collectionId.toString(),
          'title': title,
        },
      );

  toComicListByClassify({required String title, required int classId}) =>
      toNamed(
        Routes.comicListByClassify,
        parameters: {
          'title': title,
          'classId': classId.toString(),
        },
      );

  toComicPlay({required int comicsId, int chapterId = 0}) async {
    if (Get.find<UserService>().isVIP == false) {
      permissionToast(Get.context!, desc: "VIP专属内容", info: "快去开通VIP吧");

      return;
    }

    if (chapterId != 0) {
      toNamed(
        Routes.comicPlay,
        parameters: {
          'comicsId': comicsId.toString(),
          'chapterId': chapterId.toString(),
        },
      );

      return;
    }

    ComicDetailModel result = await httpInstance.get(
        url: "comics/base/info",
        queryMap: {
          'comicsId': comicsId,
        },
        complete: ComicDetailModel.fromJson);

    if (result.lastReadChapterId == null &&
        result.chapterList?.isEmpty == true) {
      SmartDialog.showToast("暂无章节");
      return;
    }
    toNamed(Routes.comicPlay, parameters: {
      'comicsId': comicsId.toString(),
      'chapterId':
          (result.lastReadChapterId ?? result.chapterList?[0].chapterId ?? 0)
              .toString(),
    });
  }

  ///直播
  toLivePlay(Girls model) => toNamed(Routes.liveplay, arguments: model);
}
