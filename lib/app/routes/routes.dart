/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-24 10:51:11
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-12 15:53:27
 * @FilePath: /51chigua_app/lib/app/routes/routes.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/model/station_model.dart';
import 'package:get/get.dart';
import 'package:chigua_app/common/utils/enum.dart';

import '../../common/utils/ad_jump.dart';

abstract class Routes {
  Routes._();

  // To Do 测试用
  static const currentPlayList = '/currentPlayList';

  static const no_net_work = '/no_net_work';
  static const noSignal = '/no_signal';
  static const main = '/home';

  static const launch = '/launch';
  static const videoplay = '/videoplay';
  static const search = '/search';
  static const searchresult = '/searchresult';
  static const videotag = '/videotag';
  static const producer = '/producer';
  static const creatorlist = '/creatorlist';
  static const starlist = '/starlist';
  static const vip = '/vip';
  static const recharge = '/recharge';
  static const vipRecord = '/vipRecord';
  static const rechargeRecord = '/rechargeRecord';
  static const shareRecord = '/shareRecord';
  static const annews = '/annews';
  static const commonplayer = '/commonplayer';
  static const webview = '/webview';

  static const liveplay = '/liveplay';

  static const minebuy = '/mine/minebuy';

  static const profitmain = "/profitmain";
  static const imageviewer = '/imageviewer';
  static const rechargehint = '/rechargehint';

  ///community
  static const topicDetail = '/community/topicDetail';
  static const bloggerDetail = '/community/bloggerDetail';
  static const postCommunity = '/community/post';
  static const communityDetail = '/community/communityDetail';

  ///unbox
  static const unboxPage = '/unbox/unboxPage';

  static const adultGameListByCollection = '/adult/game/list/by/collection';
  static const comicListByClassify = '/comic/list/by/classify';

  static const comicPlay = '/comic/play';

  //comics
  static const bookshelf = '/bookshelf';

  ///novel(小说)
  static const novel = '/novel';
  static const novel_search = '/novel/search';
  static const novel_search_result = '/novel/search/result';
  static const novel_tag = '/novel/tag';
  static const novel_details = '/novel/details';

  /// product
// static const productDetail = '/product/detail';

  /// resource
// static const resourceDetail = '/resource/detail';

  ///>>>>>>>>>>>>>>>>>>>>>>>>>>mine>>>>>>>>>>>>>>>>>>>>>>>>>
  static const mine_message_center = '/mine/message_center'; // 消息中心
  static const mine_settings = '/mine/settings'; // 设置
  static const mine_register_login = '/mine/register_login'; // 注册和登陆
  static const mine_followers_fans = '/mine/followers_fans'; // 关注和粉丝
  static const mine_dynamic = '/mine/dynamic'; // 关注和粉丝
  static const mine_membership_center = '/mine/membership_center'; // 会员中心
  static const mine_balance_details = '/mine/balance_details'; // 余额明细
  static const mine_membership_center_cashback_challenge =
      '/mine/membership_center/cashback_challenge'; // 返现挑战
  static const mine_membership_center_rules_description =
      '/mine/membership_center/rules_description'; //规则
  static const mine_subscriptions = '/mine/subscriptions'; // 订阅
  static const mine_favorites_history = '/mine/favorites'; // 喜欢
  static const mine_purchases = '/mine/purchases'; // 购买
  static const mine_change_icon = '/mine/change_icon'; // 更换图标
  static const mine_earn_by_sharing = '/mine/earn_by_sharing'; // 分享赚钱
  static const mine_download_records = '/mine/download_records'; // 下载记录
  static const mine_join_group = '/mine/join_group'; // 加群
  ///<<<<<<<<<<<<<<<<<<<<<<<<<mine<<<<<<<<<<<<<<<<<<<<<<<<<<

  //  视频
  static const gossipRankHistory = '/gossipRankHistory';
  static const mianFeiKanPian = '/mianFeiKanPian';
  static const meiRiFuLi = '/meiRiFuLi';
  static const meiRiFuLiRule = '/meiRiFuLi/rule';
  static const stationDetail = '/stationDetail';
}

// 带参页面，统一写到这里
extension ToNamedWithParamsGet on GetInterface {
  offHome({int tabIndex = 0}) => offNamed('${Routes.main}/$tabIndex');

  toPlayVideo({required int videoId}) => toNamed(
        Routes.videoplay,
        parameters: {
          'id': videoId.toString(),
        },
      );

  toComonVideoPlay({required String url, double? asp}) =>
      toNamed(Routes.commonplayer,
          arguments: url,
          parameters: asp != null ? {'asp': asp.toString()} : null);

  toAiHome([AiTabName? tab]) {
    jump2Ai();
  }

  toImageViewer(List<String> images, {int? currentIndex}) => toNamed(
        Routes.imageviewer,
        arguments: images,
        parameters: currentIndex != null
            ? {
                "index": currentIndex.toString(),
              }
            : {},
      );

// toProductDetail({required int id}) => toNamed(
//       Routes.productDetail,
//       parameters: {'id': id.toString()},
//     );

// toResourceDetail({required int id}) => toNamed(
//       Routes.resourceDetail,
//       parameters: {'id': id.toString()},
//     );

  toTopicDetail({required String name, required String topicId}) => toNamed(
        Routes.topicDetail,
        parameters: {
          'name': name,
          'topicId': topicId,
        },
      );

  toBloggerDetail({required int userId}) => toNamed(
        Routes.bloggerDetail,
        parameters: {
          'userId': '$userId',
        },
      );

  toCommunityDetail({required int dynamicId}) => toNamed(
        Routes.communityDetail,
        parameters: {
          'dynamicId': '$dynamicId',
        },
      );

  toPostCommunity({required int type}) =>
      toNamed(Routes.postCommunity, parameters: {
        'type': '$type',
      });

  toStationDetail(StationModel station) => toNamed(
        Routes.stationDetail,
        arguments: {'station': station},
      );

  toUnboxPage() => toNamed(
        Routes.unboxPage,
      );
}
