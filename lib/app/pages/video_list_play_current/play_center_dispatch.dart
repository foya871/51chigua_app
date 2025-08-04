/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 20:50:02
 * @LastEditTime: 2024-12-03 19:14:47
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/video_list_play_current/play_center_dispatch.dart
 */
import 'dart:async';

import 'package:chigua_app/app/services/user_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:video_player/video_player.dart';

import '../../../common/components/common_permission_toast.dart';
import '../../../common/http/api_service.dart';
import '../../../common/popups/buy_gold_bottom_sheet.dart';
import '../../../common/popups/buy_vip_bottom_sheet.dart';
import '../../../common/utils/enum.dart';
import '../../../common/utils/logger.dart';
import '../../api/api.dart';
import '../../model/play/video_detail_model.dart';
import '../../../common/utils/color.dart';
import '../player/views/av_player_loading.dart';

///播放调度中心，多个列表订阅这个调度中心，保证同一时间只会播放一个视频
class PlayCenterDispatch extends GetxService with ChangeNotifier {
  static const aspRatio = 400 / 206;
  int currentVideoId = 0;
  VideoDetail? currentModel;
  bool playerInitialized = false;

  ///播放器
  Player? player;
  VideoController? playerVC;
  StreamSubscription<bool>? _endSubs;

  void resetPlayer() async {
    currentVideoId = 0;
    playerInitialized = false;
    if (player != null) {
      player?.stop().then((_) {
        notifyListeners();
      });
    } else {
      notifyListeners();
    }
  }

  //切源
  changePlayerSource(int videoId) async {
    currentVideoId = videoId;
    resetPlayer();
    try {
      VideoDetail? resp = await httpInstance.get<VideoDetail>(
        url: "video/getVideoById",
        complete: VideoDetail.fromJson,
        queryMap: {"videoId": videoId},
      );
      if (resp == null) return;
      currentModel = resp;

      final config = PlayerConfiguration(
        muted: false,
        title: '',
        osc: true,
        ready: () {
          playerInitialized = true;
          notifyListeners();
        },
      );
      player = Player(configuration: config);
      playerVC = VideoController(player!,configuration: VideoControllerConfiguration(
      enableHardwareAcceleration: !GetPlatform.isAndroid,
      ));

      ///播放结束监听
      _endSubs = player!.stream.completed.listen((e) {
        if (e) {
          player!.seek(const Duration(seconds: 0)).then((_) {
            player!.play().then((_) {
              ///
              if (currentModel!.canWatch == false &&
                  Get.isBottomSheetOpen == false) {
                //预览结束
                if (Get.isDialogOpen == false) {
                  permissionAction(needTip: true);
                }
              }
            });
          });
        }
      });
      player?.open(Media(resp.authPlayUrl.toString()));
    } catch (_) {
      logger.d('error >> $_');
    }
  }

  ///权限处理
  void permissionAction({bool needTip = false}) {
    final type = currentModel!.reasonType ?? VideoReasonTypeValueEnum.VIP;
    final isPay = type == VideoReasonTypeValueEnum.NeedPay;
    if (isPay) {
      if (needTip) {
        permissionToast(Get.context!,
            desc: '完整版视频需要${currentModel!.priceText}金币才能观看',
            oktitle: "确认支付",
            info: '您确认支付吗？',
            okAction: buyAction);
      } else {
        buyAction();
      }
      return;
    }
    if (Get.isBottomSheetOpen == true) return;
    BuyVipBottomSheet().show();
  }

  ///买视频
  buyAction() async {
    final us = Get.find<UserService>();
    if (us.assets.gold! < currentModel!.price!) {
      BuyGoldBottomSheet(needGold: currentModel!.price!).show();
      return;
    }

    SmartDialog.showLoading(msg: "购买中...", alignment: Alignment.center);
    final resp = await Api.buyVideo(videoId: currentVideoId);
    SmartDialog.dismiss();
    if (resp) {
      SmartDialog.showToast("购买成功!", alignment: Alignment.center);
      changePlayerSource(currentVideoId);
    }
  }
}
