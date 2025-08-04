/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:56:27
 * @LastEditTime: 2025-07-29 00:46:47
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/controllers/video_play_controller.dart
 */

import 'dart:async';
import 'package:chigua_app/app/model/play/time_discount_model.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/common/components/common_permission_toast.dart';
import 'package:chigua_app/common/components/dialog.dart';
import 'package:chigua_app/common/components/diolog/loading/loading_view.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/env/environment_service.dart';
import 'package:chigua_app/common/components/ad/ad_info_model.dart';
import 'package:chigua_app/app/model/play/cdn_model.dart';
import 'package:chigua_app/app/model/play/video_detail_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:get/get.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import '../../../../common/http/api_service.dart';
import '../../../../common/popups/buy_gold_bottom_sheet.dart';
import '../../../../common/popups/buy_vip_bottom_sheet.dart';
import '../../../../common/utils/logger.dart';
import '../../../model/video_base_model.dart';
import '../../../../common/utils/enum.dart';

class VideoPlayController extends GetxController with StateMixin {
  static double get aspRatio => 400 / 226.0;
  static double get videoH => Get.width / aspRatio;

  static final permissionH = 40.w;

  RxBool playerInitialized = false.obs;
  RxBool showPauseAd = false.obs;

  Rx<TimeDiscountModel> discount = TimeDiscountModel.fromJson({}).obs;

  Rx<VideoDetail> video = VideoDetail.fromJson({}).obs;
  RxList<VideoBaseModel> guessLikeItems = <VideoBaseModel>[].obs;
  RxList<AdInfoModel> ads = <AdInfoModel>[].obs;
  RxList<CdnRsp> lines = <CdnRsp>[].obs;
  Rx<AdInfoModel> pauseAd = AdInfoModel.fromJson({}).obs;

  VideoController? playerVC;
  Player? player;
  StreamSubscription<bool>? _completePosSubs;
  StreamSubscription<bool>? _playingSubs;
  StreamSubscription<Duration>? _positionSubs;

  VideoState? videoState;

  ///左下角倒计时广告
  int timerAdCount = 0;
  RxBool showTimerAd = false.obs;
  Timer? timerTimer;
  AdInfoModel timerAd = AdInfoModel.fromJson({});

  bool get _timerAdIsNull => timerAd.adId == AdInfoModel.fromJson({}).adId;

  ///开头广告
  int startTimerAdCount = 0;
  RxBool showStartAd = false.obs;
  Timer? startAdTimer;
  AdInfoModel startAd = AdInfoModel.fromJson({});

  bool get _startAdIsNull => startAd.adId == AdInfoModel.fromJson({}).adId;
  var _startPlay = false;

  @override
  void onInit() {
    final videoId = int.tryParse(Get.parameters['id'] ?? '');
    if (videoId == null) return;
    ads.value = AdUtils().getAdLoadInOrder(AdApiType.INSERT_ICON);

    _fetchTimeDiscount();
    fetchAllPlayLines();
    Get.find<UserService>().updateAPIAssetsInfo();
    fetchVideoDetailByVideoId(videoId);
    super.onInit();
  }

  _resetBeforePlay() {
    player?.pause();
    _startPlay = false;
    videoState = null;
    playerInitialized.value = false;
    _completePosSubs?.cancel();
    _playingSubs?.cancel();
    showPauseAd.value = false;
    final tryAd = AdUtils().getAdInfo(AdApiType.LONG_VIDEO_PAUSE);
    if (tryAd != null) {
      pauseAd.value = tryAd;
    }

    //开头广告
    startAdTimer?.cancel();
    showStartAd.value = false;
    startAd = AdInfoModel.fromJson({});
    final startItem = AdUtils().getAdInfo(AdApiType.LONG_VIDEO_PLAY_START);
    if (startItem != null) {
      startAd = startItem;
      startTimerAdCount = startAd.minStaySecond ?? 10;
    }

    ///倒计时广告
    timerTimer?.cancel();
    showTimerAd.value = false;
    timerAd = AdInfoModel.fromJson({});
    final _ = AdUtils().getAdInfo(AdApiType.PLAY_PAGE_THUMBNAIL);
    if (_ != null) {
      timerAd = _;
      timerAdCount = _.minStaySecond ?? 10;
    }
  }

  //切换播放源
  fetchVideoDetailByVideoId(int videoId) async {
    change(null, status: RxStatus.loading());
    final resp = await Api.fetchVideoDetailByVideoId(videoId: videoId);
    if (resp == null) {
      change(null, status: RxStatus.error());
      return;
    }
    video.value = resp;
    video.refresh();
    change(null, status: RxStatus.success());
    fetchGuessLikeList(videoId);

    ///更换源
    _changePlayPath(resp.authPlayUrl.toString());
  }

  _updateUI() => update();

  ///更换播放源
  _changePlayPath(String videoURL) async {
    _resetBeforePlay();

    if (player == null) {
      final config = PlayerConfiguration(
        muted: false, //web下静音可以实现自动播放
        title: '',
        osc: true,
        ready: () {
          playerInitialized.value = true;
          _updateUI.call();
        },
      );
      player = Player(configuration: config);
      playerVC = VideoController(player!,
          configuration: VideoControllerConfiguration(
            enableHardwareAcceleration: !GetPlatform.isAndroid,
          ));
      player!.open(Media(videoURL), play: _startAdIsNull);
    } else {
      await _reportHistory();
      await player?.pause();
      await player?.stop();
      player?.open(Media(videoURL), play: _startAdIsNull).then((___) {
        playerInitialized.value = true;
        _updateUI.call();
      });
    }
    _addVideoListeners();
    _startAdTimerStart();
  }

  bool get isVideoEmpty =>
      video.value.videoId == VideoDetail.fromJson({}).videoId;

  bool get isPauseAdEmpty =>
      pauseAd.value.adId == AdInfoModel.fromJson({}).adId;

  bool get _canWatch => !isVideoEmpty && video.value.canWatch == true;

  void _tryPermissionCatch() {
    if (!_canWatch) {
      final isFull = videoState != null &&
          videoState?.mounted == true &&
          videoState?.isFullscreen() == true;
      if (isFull) {
        // videoState!.exitFullscreen().then((_) {
        //   if (!kIsWeb) {
        //     SystemChrome.setPreferredOrientations(
        //         [DeviceOrientation.portraitUp]);
        //   }
        //   permissionAction();
        // });
      } else {
        permissionAction();
      }
    }
  }

  ///添加监听器
  _addVideoListeners() {
    _completePosSubs = player!.stream.completed.listen(_completeListener);
    _playingSubs = player!.stream.playing.listen(_playingListener);
    _positionSubs = player!.stream.position.listen(_postionListener);
  }

  ///播放结束
  void _completeListener(bool event) {
    if (event) {
      _tryPermissionCatch();
      player!.seek(Duration.zero).then((_) {
        player?.play();
      });
    }
  }

  ///正在播放
  void _playingListener(bool event) {
    if (event) {
      ///正在播放
      if (showPauseAd.value) {
        showPauseAd.value = false;
        _updateUI();
      }
    } else {
      ///暂停了
      if (!showPauseAd.value) {
        showPauseAd.value = true;
        _updateUI();
      }
    }
  }

  ///开头
  _startAdTimerStart() {
    if (!_startAdIsNull) {
      showStartAd.value = true;
      startAdTimer = Timer.periodic(
        const Duration(seconds: 1),
        (timer) {
          if (startTimerAdCount > 0) {
            startTimerAdCount -= 1;
          } else {
            timer.cancel();
            showStartAd.value = false;
            player?.play();
          }
          _updateUI();
        },
      );
    }
  }

  ///播放进度
  void _postionListener(Duration pos) {
    if (!_startPlay && pos.inMilliseconds > 500) {
      _startPlay = true;
      _timerAdStart();
      if (!kIsWeb) {
        player!.seek(Duration.zero).then((_) {
          player!.play();
        });
      }
    }
  }

  ///左下角倒计时
  _timerAdStart() {
    if (!_timerAdIsNull && !showTimerAd.value) {
      showTimerAd.value = true;
      timerTimer = Timer.periodic(
        const Duration(seconds: 1),
        (timer) {
          if (timerAdCount > 0) {
            timerAdCount -= 1;
          } else {
            timer.cancel();
            showTimerAd.value = false;
          }
          _updateUI();
        },
      );
    }
  }

  _disposeAction() {
    _reportHistory();
    _completePosSubs?.cancel();
    _positionSubs?.cancel();
    _playingSubs?.cancel();
    startAdTimer?.cancel();
    timerTimer?.cancel();
    player?.dispose();
  }

  @override
  void onClose() {
    logger.d('release memory>>>>>');
    _disposeAction();
    super.onClose();
  }

  ///切换线路
  void changeLine(CdnRsp resp) {
    video.update((val) => val?.cdnRes = resp);
    _changePlayPath(Environment.buildAuthPlayUrlString(
        videoUrl: video.value.videoUrl,
        authKey: video.value.authKey,
        id: resp.id));
  }

  ///权限处理
  void permissionAction({bool needTip = false}) {
    if (isFullscreen(Get.context!)) return;
    final type = video.value.reasonType ?? VideoReasonTypeValueEnum.VIP;
    final isPay = type == VideoReasonTypeValueEnum.NeedPay;
    if (isPay) {
      if (needTip) {
        permissionToast(Get.context!,
            desc: '完整版视频需要${video.value.priceText}金币才能观看',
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

////////////业务操作接口处理

  ///限时折扣广告
  _fetchTimeDiscount() async {
    final u = await Api.timeDiscount();
    if (u != null) discount.value = u;
  }

//猜你喜欢
  fetchGuessLikeList(int videoId) async {
    final items = await Api.fetchGuessLikeVideoList(videoId: videoId);
    if (items != null) guessLikeItems.value = items;
    update();
  }

  //点赞
  likeAction() async {
    await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          await httpInstance.post(
              url: video.value.like!
                  ? 'video/cancelVideoLike'
                  : 'video/likeVideo',
              body: {"videoId": video.value.videoId!});
        });

    video.value.like = !video.value.like!;
    video.value.fakeLikes = video.value.like!
        ? video.value.fakeLikes! + 1
        : video.value.fakeLikes! - 1;
    update();
  }

  //收藏
  collectAction() async {
    await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          await httpInstance.post(
              url: video.value.favorite!
                  ? 'video/cancelVideoFavorite'
                  : 'video/favoriteVideo',
              body: {"videoId": video.value.videoId!});
        });
    video.value.favorite = !video.value.favorite!;
    update();
  }

  /// 购买
  buyAction() async {
    final ok = Get.find<UserService>().checkGold(video.value.price ?? 0);
    if (!ok) {
      if (Get.isBottomSheetOpen == true) return;
      BuyGoldBottomSheet(needGold: video.value.price!).show();
      return;
    }
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.buyVideo(videoId: video.value.videoId!);
        });
    if (resp) {
      showToast("购买成功!");
      fetchVideoDetailByVideoId(video.value.videoId ?? 0);
      Get.find<UserService>().updateAPIAssetsInfo();
    }
  }

  /// 获取全部的线路
  fetchAllPlayLines() async {
    final rsp = await Api.fetchCdnLines();
    if (rsp != null) {
      lines.value = rsp;
    }
  }

  ///上报观影记录
  _reportHistory() async {
    if (player == null || !playerInitialized.value) return;
    if (isVideoEmpty) return;
    if (video.value.canWatch == false) return;
    final currentSeconds = player!.state.position.inSeconds;
    if (currentSeconds < 5) return;
    //上报
    await Api.uploadWatchRc(
        duration: video.value.playTime ?? 0,
        lookType: _lookType(),
        videoId: video.value.videoId!,
        progress: currentSeconds);
  }

  ///观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
  int _lookType() {
    /////视频类型：0-普通视频 1-VIP视频 2-付费视频
    int n = video.value.videoType!;
    switch (n) {
      case 0:
        return 1;
      case 1:
        return 2;
      case 2:
        return 3;
      default:
        return 0;
    }
  }
}
