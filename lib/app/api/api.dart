/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-05 19:34:53
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-26 19:38:17
 * @FilePath: /51chigua_app/lib/app/api/api.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:typed_data';

import 'package:chigua_app/app/model/adult_game_model/adult_game_model.dart';
import 'package:chigua_app/app/model/announcement/announcement.dart';
import 'package:chigua_app/app/model/check_in/check_in_models.dart';
import 'package:chigua_app/app/model/chigua/chigua_baseModel.dart';
import 'package:chigua_app/app/model/comics/comics_base.dart';
import 'package:chigua_app/app/model/community/archive_model.dart';
import 'package:chigua_app/app/model/community/community_classify_model.dart';
import 'package:chigua_app/app/model/community/community_release_model.dart';
import 'package:chigua_app/app/model/community/topic_model.dart';
import 'package:chigua_app/app/model/discount/discount_models.dart';
import 'package:chigua_app/app/model/discover_video_classify_model/discover_video_classify_model.dart';
import 'package:chigua_app/app/model/discover_video_tag_model/discover_video_tag_model.dart';
import 'package:chigua_app/app/model/global_hotspot/global_hotspot_models.dart';
import 'package:chigua_app/app/model/lives_model.dart';
import 'package:chigua_app/app/model/mine/advertisement_for_rent_model.dart';
import 'package:chigua_app/app/model/mine/balance_details_model.dart';
import 'package:chigua_app/app/model/mine/cards_pack_model.dart';
import 'package:chigua_app/app/model/mine/challenge_completion_notice_model.dart';
import 'package:chigua_app/app/model/mine/fans_follower_model.dart';
import 'package:chigua_app/app/model/mine/gold_model.dart';
import 'package:chigua_app/app/model/mine/message_conter_model.dart';
import 'package:chigua_app/app/model/mine/my_subscribe_model.dart';
import 'package:chigua_app/app/model/mine/official_community_model.dart';
import 'package:chigua_app/app/model/mine/service_model.dart';
import 'package:chigua_app/app/model/mine/subscribe_config_model.dart';
import 'package:chigua_app/app/model/mine/system_notice_model.dart';
import 'package:chigua_app/app/model/mine/user_challenge_info_model.dart';
import 'package:chigua_app/app/model/mine/user_challenge_task_model.dart';
import 'package:chigua_app/app/model/mine/vip_card_model.dart';
import 'package:chigua_app/app/model/mine/zero_purchase_model.dart';
import 'package:chigua_app/app/model/pay/recharge_request_model.dart';
import 'package:chigua_app/app/model/pay/recharge_resp_model.dart';
import 'package:chigua_app/app/model/user/gold_card_model.dart';
import 'package:chigua_app/app/model/user/user_info_model.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../common/http/api_service.dart';
import '../../common/utils/enum.dart';
import '../model/advertisements/app_update.dart';
import '../model/blogger/blogger_video_collection.dart';
import '../model/classify/classify_models.dart';
import '../model/comment/comment_model.dart';
import '../model/community/community_model.dart';
import '../model/community/community_topic_model.dart';
import '../model/content_model.dart';
import '../model/deduct/deduct_models.dart';
import '../model/episode/episode_models.dart';
import '../model/mine/share_link_model.dart';
import '../model/play/cdn_model.dart';
import '../model/play/time_discount_model.dart';
import '../model/play/video_detail_model.dart';
import '../model/search/search_hot_model.dart';
import '../model/station_model.dart';
import '../model/tag/classify_tags_model.dart';
import '../model/video_actress_model.dart';
import '../model/video_base_model.dart';
import '../services/storage_service.dart';

part 'api_check_in.dart';
part 'api_classify.dart';
part 'api_community.dart';
part 'api_content.dart';
part 'api_deduct.dart';
part 'api_discover.dart';
part 'api_episode.dart';
part 'api_global.dart';
part 'api_gossip.dart';
part 'api_info_promotion.dart';
part 'api_mine.dart';
part 'api_player.dart';
part 'api_rech.dart';
part 'api_search.dart';
part 'api_station.dart';
part 'api_sys.dart';
part 'api_user.dart';
part 'api_video.dart';

class _Api {}

// ignore: non_constant_identifier_names
final Api = _Api();
