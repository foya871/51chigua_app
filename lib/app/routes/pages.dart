/*
 * @Author: wangdazhuang
 * @Date: 2024-08-16 16:31:12
 * @LastEditTime: 2024-11-07 17:20:50
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/routes/pages.dart
 */
import 'package:chigua_app/app/launch_page.dart';
import 'package:chigua_app/app/pages/adult_game/game_list_by_collection/bindings.dart';
import 'package:chigua_app/app/pages/adult_game/game_list_by_collection/view.dart';
import 'package:chigua_app/app/pages/comics/comic_list_by_classify/controller.dart';
import 'package:chigua_app/app/pages/comics/comic_list_by_classify/view.dart';
import 'package:chigua_app/app/pages/comics/play/controller.dart';
import 'package:chigua_app/app/pages/comics/play/view.dart';
import 'package:chigua_app/app/pages/mine/dynamic/dynamic_page.dart';
import 'package:chigua_app/app/pages/mine/dynamic/dynamic_page_controller.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_controller/balance_details_page_controller.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_view/balance_details_page.dart';
import 'package:chigua_app/app/pages/mine/message_center/tab_controller/tab_all_page_controller.dart';
import 'package:chigua_app/app/pages/mine/message_center/tab_controller/tab_comment_page_controller.dart';
import 'package:chigua_app/app/pages/mine/message_center/tab_controller/tab_fans_page_controller.dart';
import 'package:chigua_app/app/pages/mine/message_center/tab_controller/tab_official_page_controller.dart';
import 'package:chigua_app/app/pages/mine/message_center/tab_controller/tab_subscriptions_page_controller.dart';
import 'package:chigua_app/app/pages/no_signal/no_net_work.dart';
import 'package:chigua_app/app/pages/player/controllers/common_video_play_controller.dart';
import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/app/pages/shi_pin/bindings/gossip_rank_history_page_bindings.dart';
import 'package:chigua_app/app/pages/shi_pin/bindings/mei_ri_fu_li_page_bindings.dart';
import 'package:chigua_app/app/pages/shi_pin/bindings/mian_fei_kan_pian_page_bindings.dart';
import 'package:chigua_app/app/pages/shi_pin/bindings/station_detail_page_bindings.dart';
import 'package:chigua_app/app/pages/shi_pin/views/gossip_rank_history_page.dart';
import 'package:chigua_app/app/pages/shi_pin/views/mei_ri_fu_li_page.dart';
import 'package:chigua_app/app/pages/shi_pin/views/mei_ri_fu_li_rule_page.dart';
import 'package:chigua_app/app/pages/shi_pin/views/mian_fei_kan_pian_page.dart';
import 'package:chigua_app/app/pages/shi_pin/views/station_detail_page.dart';
import 'package:chigua_app/app/pages/unbox/unbox_info_page.dart';
import 'package:chigua_app/app/pages/unbox/unbox_info_page_controller.dart';
import 'package:chigua_app/app/pages/video_list_play_current/video_list_data_source_controller.dart';
import 'package:chigua_app/common/components/image_viewer/image_viewer_bindings.dart';
import 'package:chigua_app/common/components/image_viewer/image_viewer_page.dart';
import 'package:chigua_app/app/pages/community/bindins/blogger_detail_page_bindings.dart';
import 'package:chigua_app/app/pages/community/bindins/community_detail_page_bindings.dart';
import 'package:chigua_app/app/pages/community/bindins/topic_detail_page_bindings.dart';
import 'package:chigua_app/app/pages/community/views/blogger_detail_page.dart';
import 'package:chigua_app/app/pages/community/views/community_detail_page.dart';
import 'package:chigua_app/app/pages/community/views/topic_detail_page.dart';
import 'package:chigua_app/app/pages/main/bindings/main_bindings.dart';
import 'package:chigua_app/app/pages/main/views/main_page.dart';
import 'package:chigua_app/app/pages/mine/change_icon/change_icon_page.dart';
import 'package:chigua_app/app/pages/mine/change_icon/change_icon_page_controller.dart';
import 'package:chigua_app/app/pages/mine/download_records/download_records_page.dart';
import 'package:chigua_app/app/pages/mine/download_records/download_records_page_controller.dart';
import 'package:chigua_app/app/pages/mine/earn_by_sharing/earn_by_sharing_page.dart';
import 'package:chigua_app/app/pages/mine/earn_by_sharing/earn_by_sharing_page_controller.dart';
import 'package:chigua_app/app/pages/mine/favorites_history/favorites_history_page.dart';
import 'package:chigua_app/app/pages/mine/favorites_history/favorites_history_page_controller.dart';
import 'package:chigua_app/app/pages/mine/favorites_history/tab_controller/tab_chigua_page_controller.dart';
import 'package:chigua_app/app/pages/mine/favorites_history/tab_controller/tab_comics_page_controller.dart';
import 'package:chigua_app/app/pages/mine/favorites_history/tab_controller/tab_dynamic_page_controller.dart';
import 'package:chigua_app/app/pages/mine/favorites_history/tab_controller/tab_video_page_controller.dart';
import 'package:chigua_app/app/pages/mine/followers_fans/followers_fans_page.dart';
import 'package:chigua_app/app/pages/mine/followers_fans/followers_fans_page_controller.dart';
import 'package:chigua_app/app/pages/mine/join_group/join_group_page.dart';
import 'package:chigua_app/app/pages/mine/join_group/join_group_page_controller.dart';
import 'package:chigua_app/app/pages/mine/membership_center/membership_center_page.dart';
import 'package:chigua_app/app/pages/mine/membership_center/membership_center_page_controller.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_controller/cashback_challenge_page_controller.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_controller/tab_card_pack_page_controller.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_controller/tab_wallet_page_controller.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_controller/tab_zero_cost_purchase_page_controller.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_view/cashback_challenge_page.dart';
import 'package:chigua_app/app/pages/mine/membership_center/tab_view/rules_description_page.dart';
import 'package:chigua_app/app/pages/mine/message_center/message_center_page.dart';
import 'package:chigua_app/app/pages/mine/message_center/message_center_page_controller.dart';
import 'package:chigua_app/app/pages/mine/purchases/purchases_page.dart';
import 'package:chigua_app/app/pages/mine/purchases/purchases_page_controller.dart';
import 'package:chigua_app/app/pages/mine/register_login/register_login_page.dart';
import 'package:chigua_app/app/pages/mine/register_login/register_login_page_controller.dart';
import 'package:chigua_app/app/pages/mine/settings/settings_page.dart';
import 'package:chigua_app/app/pages/mine/settings/settings_page_controller.dart';
import 'package:chigua_app/app/pages/mine/subscriptions/subscriptions_page.dart';
import 'package:chigua_app/app/pages/mine/subscriptions/subscriptions_page_controller.dart';
import 'package:chigua_app/app/pages/no_signal/no_signal.dart';
import 'package:chigua_app/app/pages/player/common_player_page.dart';
import 'package:chigua_app/app/pages/player/video_play_page.dart';

// import 'package:chigua_app/app/pages/products/product_detil_page.dart';
// import 'package:chigua_app/app/pages/resource/resource_detail_page.dart';

import 'package:chigua_app/app/pages/search/result/search_result_bindings.dart';
import 'package:chigua_app/app/pages/search/result/search_result_page.dart';
import 'package:chigua_app/app/pages/search/search_page.dart';
import 'package:chigua_app/app/pages/search/search_page_bindings.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:get/get.dart';

import '../pages/live/live_play_page.dart';
import '../pages/live/live_play_page_controller.dart';
import '../pages/player/controllers/av_recommend_controller.dart';
import '../pages/video_list_play_current/video_list_play_current_page.dart';

class Pages {
  Pages._();

  static final pages = [
    ///To Do 测试用
    GetPage(
      name: Routes.currentPlayList,
      page: () => const VideoListPlayCurrentPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<VideoListDataSourceController>(
            () => VideoListDataSourceController());
      }),
    ),
    GetPage(name: Routes.no_net_work, page: () => const NoNetWork()),
    GetPage(name: Routes.noSignal, page: () => const NoSignalPage()),
    GetPage(
      name: Routes.main,
      page: () => const MainPage(),
      binding: MainBindings(),
    ),
    GetPage(
      name: Routes.launch,
      page: () => const LaunchPage(),
    ),
    GetPage(
      name: Routes.videoplay,
      page: () => const VideoPlayPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<VideoPlayController>(() => VideoPlayController());
        Get.lazyPut<AvRecommendController>(() => AvRecommendController());
      }),
    ),
    GetPage(
      name: Routes.liveplay,
      page: () => const LivePlayPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LivePlayPageController>(() => LivePlayPageController());
      }),
    ),
    GetPage(
      name: Routes.search,
      page: () => const SearchPage(),
      binding: SearchPageBindings(),
    ),
    GetPage(
      name: Routes.searchresult,
      page: () => const SearchResultPage(),
      binding: SearchResultBindings(),
    ),
    GetPage(
      name: Routes.commonplayer,
      page: () => const CommonPlayerPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CommonVideoPlayerController>(
            () => CommonVideoPlayerController());
      }),
    ),
    GetPage(
      name: Routes.imageviewer,
      page: () => const ImageViewer(),
      binding: ImageViewerBindings(),
    ),
    GetPage(
      name: Routes.gossipRankHistory,
      page: () => const GossipRankHistoryPage(),
      binding: GossipRankHistoryPageBindings(),
    ),
    GetPage(
      name: Routes.mianFeiKanPian,
      page: () => const MianFeiKanPianPage(),
      binding: MianFeiKanPianPageBindings(),
    ),
    GetPage(
      name: Routes.meiRiFuLi,
      page: () => const MeiRiFuLiPage(),
      binding: MeiRiFuLiPageBindings(),
    ),
    GetPage(
      name: Routes.meiRiFuLiRule,
      page: () => const MeiRiFuLiRulePage(),
    ),
    GetPage(
      name: Routes.stationDetail,
      page: () => const StationDetailPage(),
      binding: StationDetailPageBindings(),
    ),
    GetPage(
      name: Routes.adultGameListByCollection,
      page: () => const GameListByCollection(),
      binding: GameListByCollectionBindings(),
    ),
    GetPage(
      name: Routes.comicListByClassify,
      page: () => const ComicListByClassify(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ComicListByClassifyController>(
            () => ComicListByClassifyController());
      }),
    ),
    GetPage(
      name: Routes.comicPlay,
      page: () => const ComicPlay(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ComicPlayController>(() => ComicPlayController());
      }),
    ),

    ...content,
    ...unbox,
    ...mine,
  ];

  static final content = <GetPage>[
    GetPage(
      name: Routes.topicDetail,
      page: () => TopicDetailPage(),
      binding: TopicDetailPageBinding(),
    ),
    GetPage(
      name: Routes.bloggerDetail,
      page: () => BloggerDetailPage(),
      binding: BloggerDetailPageBindings(),
    ),
    GetPage(
      name: Routes.communityDetail,
      page: () => const CommunityDetailPage(),
      binding: CommunityDetailPageBindings(),
    ),
  ];

  static final unbox = <GetPage>[
    GetPage(
      name: Routes.unboxPage,
      page: () => const UnboxInfoPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => UnboxInfoPageController());
      }),
    ),
  ];

  static final mine = <GetPage>[
    GetPage(
      name: Routes.mine_message_center,
      page: () => const MessageCenterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MessageCenterPageController>(
            () => MessageCenterPageController());
        Get.lazyPut<TabAllPageController>(() => TabAllPageController());
        Get.lazyPut<TabOfficialPageController>(
            () => TabOfficialPageController());
        Get.lazyPut<TabSubscriptionsPageController>(
            () => TabSubscriptionsPageController());
        Get.lazyPut<TabCommentPageController>(() => TabCommentPageController());
        Get.lazyPut<TabFansPageController>(() => TabFansPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_settings,
      page: () => const SettingsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SettingsPageController>(() => SettingsPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_register_login,
      page: () => const RegisterLoginPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RegisterLoginPageController>(
            () => RegisterLoginPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_dynamic,
      page: () => const DynamicPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DynamicPageController>(() => DynamicPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_followers_fans,
      page: () => const FollowersFansPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<FollowersFansPageController>(
            () => FollowersFansPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_membership_center,
      page: () => const MembershipCenterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MembershipCenterPageController>(
            () => MembershipCenterPageController());
        Get.lazyPut<TabWalletPageController>(() => TabWalletPageController());
        Get.lazyPut<TabZeroCostPurchasePageController>(
            () => TabZeroCostPurchasePageController());
        Get.lazyPut<TabCardPackPageController>(
            () => TabCardPackPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_balance_details,
      page: () => const BalanceDetailsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<BalanceDetailsPageController>(
            () => BalanceDetailsPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_membership_center_cashback_challenge,
      page: () => const CashbackChallengePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CashbackChallengePageController>(
            () => CashbackChallengePageController());
      }),
    ),
    GetPage(
      name: Routes.mine_membership_center_rules_description,
      page: () => RulesDescriptionPage(),
    ),
    GetPage(
      name: Routes.mine_subscriptions,
      page: () => const SubscriptionsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SubscriptionsPageController>(
            () => SubscriptionsPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_favorites_history,
      page: () => const FavoritesHistoryPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<FavoritesHistoryPageController>(
            () => FavoritesHistoryPageController());
        Get.lazyPut<TabVideoPageController>(() => TabVideoPageController());
        Get.lazyPut<TabChiguaPageController>(() => TabChiguaPageController());
        Get.lazyPut<TabDynamicPageController>(() => TabDynamicPageController());
        Get.lazyPut<TabComicsPageController>(() => TabComicsPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_purchases,
      page: () => const PurchasesPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<PurchasesPageController>(() => PurchasesPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_change_icon,
      page: () => const ChangeIconPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ChangeIconPageController>(() => ChangeIconPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_earn_by_sharing,
      page: () => const EarnBySharingPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<EarnBySharingPageController>(
            () => EarnBySharingPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_download_records,
      page: () => const DownloadRecordsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DownloadRecordsPageController>(
            () => DownloadRecordsPageController());
      }),
    ),
    GetPage(
      name: Routes.mine_join_group,
      page: () => const JoinGroupPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<JoinGroupPageController>(() => JoinGroupPageController());
      }),
    ),
  ];
}
