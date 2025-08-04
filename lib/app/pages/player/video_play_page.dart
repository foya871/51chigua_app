/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:55:58
 * @LastEditTime: 2025-07-28 23:20:37
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/player/video_play_page.dart
 */
import 'dart:async';

import 'package:chigua_app/app/pages/player/views/av_feed_back.dart';
import 'package:chigua_app/app/pages/player/views/av_pause_ad.dart';
import 'package:chigua_app/app/pages/player/views/av_permission_box.dart';
import 'package:chigua_app/app/pages/player/views/av_player_loading.dart';
import 'package:chigua_app/app/pages/player/views/start_ad.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/app_bar/app_bar_view.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/app/pages/player/views/av_tabs.dart';
import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:visibility_detector/visibility_detector.dart';
import './views/media_kit_custom_controls.dart' as custom;
import 'views/timer_ad.dart';

class VideoPlayPage extends GetView<VideoPlayController> {
  const VideoPlayPage({super.key});

  _buildVideoRenderBox(BuildContext context) {
    final videoH = VideoPlayController.videoH;
    const themColor = COLOR.themeSelectedColor;
    final themeData = MaterialVideoControlsThemeData(
      seekBarPositionColor: themColor,
      seekBarThumbColor: themColor,
      seekBarAlignment: Alignment.center,
      bufferingIndicatorBuilder: (_) => const AvPlayerLoading(),
    );
    final controls = MaterialVideoControlsTheme(
      normal: themeData,
      fullscreen: themeData,
      child: custom.MediaKitCustomControls(
        buildContext: context,
        viewSize: Size(Get.width, videoH),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
      ),
    );

    var h = VideoPlayController.videoH;
    if (isFullscreen(context)) h = MediaQuery.of(context).size.height;

    return Video(
      width: double.infinity,
      height: h,
      key: key,
      controller: controller.playerVC!,
      controls: (_) {
        logger.d('isFullScreen>>>>${_.isFullscreen()}');
        controller.videoState = _;
        return controls;
      },
      onEnterFullscreen: () async {
        _autoPlay(controller, context);
      },
      onExitFullscreen: () async {
        _autoPlay(controller, context);
      },
    );
  }

  ///反馈
  void _feedBack() {
    final controller = Get.find<VideoPlayController>();
    if (controller.isVideoEmpty) return;
    final video = controller.video.value;
    SmartDialog.showLoading(
      msg: '',
      clickMaskDismiss: true,
      animationBuilder: (controller, child, animationParam) {
        return AvFeedBack(video: video);
      },
    );
  }

  ///反馈
  Widget _builFeedback() {
    return Text('视频反馈', style: kTextStyle(COLOR.color_666666, fontsize: 14.w))
        .marginOnly(right: 12.w)
        .onTap(_feedBack);
  }

  AppBarView _appBar() {
    return AppBarView(
      titleText: "视频详情",
      backgroundColor: COLOR.white,
      actions: [_builFeedback()],
    );
  }

  _buildPlayerBox(BuildContext context) {
    final videoH = VideoPlayController.videoH;
    if (!controller.playerInitialized.value) return const AvPlayerLoading();
    if (controller.isVideoEmpty) return const AvPlayerLoading();
    if (controller.player == null) return const AvPlayerLoading();
    Widget w = Stack(
      children: [
        Positioned.fill(child: _buildVideoRenderBox(context)),
        AvPauseAd(vc: controller),
        TimerAd(vc: controller),
        StartAd(vc: controller),
      ],
    );

    return Container(
      width: Get.width,
      height: videoH,
      clipBehavior: Clip.hardEdge,
      decoration: const BoxDecoration(color: COLOR.black),
      child: w,
    );
  }

  void _visibleAction(VisibilityInfo info) {
    if (info.visibleFraction == 1) {
    } else if (info.visibleFraction == 0.0) {
      /// push了或者销毁了
      final isLive = Get.isRegistered<VideoPlayController>() ||
          Get.isPrepared<VideoPlayController>();
      if (isLive) {
        ///暂停
        final _ = Get.find<VideoPlayController>();
        _.player?.pause();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: false,
      child: controller.obx(
        (___) {
          final isFull = controller.videoState?.isFullscreen() ?? false;
          return Scaffold(
            backgroundColor: COLOR.white,
            appBar: isFull ? null : _appBar(),
            body: VisibilityDetector(
              key: Key('${controller.video.value.videoId ?? 0}'),
              onVisibilityChanged: _visibleAction,
              child: Column(
                children: [
                  /// 播放
                  SizedBox(
                      height: VideoPlayController.videoH,
                      child: _buildPlayerBox(context)),

                  ///权限
                  isFull
                      ? const SizedBox.shrink()
                      : AvPermissionBox(vc: controller),
                  isFull ? const SizedBox.shrink() : AvTabs(vc: controller),
                ],
              ),
            ),
          );
        },
        onLoading: const AvPlayerLoading(),
      ),
    );
  }

  ///全屏后或退出后自动播放
  void _autoPlay(VideoPlayController _, BuildContext context) {
    Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        _.player?.play();
        timer.cancel();
      },
    );
  }
}
