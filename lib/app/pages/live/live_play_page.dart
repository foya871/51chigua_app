/*
 * @Author: wangdazhuang
 * @Date: 2025-03-14 19:24:45
 * @LastEditTime: 2025-03-15 10:17:58
 * @LastEditors: wangdazhuang
 * @Description:
 * @FilePath: /bzhan_app/lib/views/live/live_play_page.dart
 */
import 'dart:async';

import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/grid_view/heighted_grid_view.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../../common/utils/ad_jump.dart';
import '../../../common/utils/utils.dart';
import '../../services/user_service.dart';
import '../player/views/av_player_loading.dart';
import 'live_play_page_controller.dart';
import "package:chigua_app/app/pages/player/views/live_kit_controls.dart"
    as live;

class LivePlayPage extends GetView<LivePlayPageController> {
  const LivePlayPage({super.key});

  ///头部
  Widget _buildHeader() {
    return SizedBox(
      height: 44.w,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            controller.model.value.avatarUrl ?? '',
            width: 34.w,
            height: 34.w,
            borderRadius: BorderRadius.circular(17.w),
            defaultPlace: AppImagePath.avatar,
          ),
          5.horizontalSpace,
          Expanded(
            child: SizedBox(
              height: 34.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(controller.model.value.username ?? '',
                      style: kTextStyle(COLOR.color_676C73, fontsize: 13.w)),
                  Row(
                    children: [
                      Icon(Icons.group, color: COLOR.color_676C73, size: 10.w),
                      5.horizontalSpace,
                      Text(
                          Utils.numFmt(
                              controller.model.value.viewersCount ?? 0),
                          style: kTextStyle(Colors.white, fontsize: 10.w)),
                    ],
                  )
                ],
              ),
            ),
          ),
          Image.asset(AppImagePath.live_share, width: 58.w, height: 28.w)
              .onTap(() => Get.toNamed(Routes.mine_earn_by_sharing)),
          15.horizontalSpace,
          Image.asset(AppImagePath.live_exit, width: 33.w, height: 33.w)
              .onTap(() => Get.back()),
        ],
      ),
    ).baseMarginHorizontal;
  }

  ///权限view
  Widget _permissionUI() {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.8),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextView(
              '温馨提示',
              textColor: Colors.white,
              textSize: 16.w,
              fontWeight: FontWeight.bold,
            ),
            10.verticalSpaceFromWidth,
            RichText(
              text: TextSpan(
                children: <InlineSpan>[
                  TextSpan(
                    text: '开通',
                    style: TextStyle(
                      fontSize: 16.w,
                      fontWeight: FontWeight.bold,
                      color: COLOR.white,
                      height: 1.5,
                    ),
                  ),
                  TextSpan(
                    text: '直播尊享卡',
                    style: TextStyle(
                      fontSize: 16.w,
                      fontWeight: FontWeight.bold,
                      color: COLOR.themeSelectedColor,
                      height: 1.5,
                    ),
                  ),
                  TextSpan(
                    text: '全站主播任你撩',
                    style: TextStyle(
                      fontSize: 16.w,
                      fontWeight: FontWeight.bold,
                      color: COLOR.white,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            15.verticalSpaceFromWidth,
            Image.asset(
              AppImagePath.live_openvip,
              width: 101.w,
              height: 32.5.w,
            )
          ],
        ),
      ).onTap(() {
        Get.toMembershipCenter(tabIndex: 0);
      }),
    );
  }

  ///视频box
  Widget _buildLiveBox() {
    if (controller.model.value.username == '' || controller.playerVC == null) {
      return SizedBox(
        height: 220.w,
        width: double.infinity,
        child: const AvPlayerLoading(),
      );
    }

    final videoH = 220.w;
    const themColor = COLOR.themeSelectedColor;
    final controls = MaterialVideoControlsTheme(
      normal: const MaterialVideoControlsThemeData(
        seekBarMargin: EdgeInsets.only(bottom: 25),
        seekBarPositionColor: themColor,
        seekBarThumbColor: themColor,
      ),
      fullscreen: const MaterialVideoControlsThemeData(
        seekBarMargin: EdgeInsets.only(bottom: 15),
        seekBarPositionColor: themColor,
        seekBarThumbColor: themColor,
      ),
      child: live.LiveKitControls(
        buildContext: Get.context!,
        viewSize: Size(Get.width, videoH),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
      ),
    );
    return SizedBox(
        width: double.infinity,
        height: 220.w,
        child: Stack(
          children: [
            Positioned.fill(
              child: Video(
                key: const Key('c-video-player'),
                controller: controller.playerVC!,
                filterQuality: FilterQuality.none,
                controls: (__) => controls,
                onEnterFullscreen: () async {
                  _autoPlay();
                },
                onExitFullscreen: () async {
                  if (controller.showPermissionUI.value) return;
                  _autoPlay();
                },
              ),
            ),
            if (controller.showPermissionUI.value) _permissionUI(),
          ],
        ));
  }

  ///推出全屏后的自动播放
  void _autoPlay() {
    Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        controller.player?.play();
        timer.cancel();
      },
    );
  }

  ///热门直播
  HeightedGridView _buildHotList() {
    return HeightedGridView.sliver(
      crossAxisCount: 2,
      itemCount: controller.hotList.length,
      itemBuilder: (context, index) {
        final itemW = (Get.width - 24.w - 8.w) / 2.0;
        final itemH = 92.w;
        final item = controller.hotList[index];
        return Container(
          width: itemW,
          height: itemH,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.w)),
          child: Stack(
            children: [
              ImageView(
                item.avatarUrl ?? '',
                width: itemW,
                height: itemH,
                borderRadius: BorderRadius.circular(10.w),
                defaultPlace: AppImagePath.placeholder,
              ),
              Positioned(
                right: 6.w,
                top: 3.w,
                child: SizedBox(
                  width: itemW,
                  height: 20.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(Icons.radio_button_checked_outlined,
                          size: 10.w, color: Colors.greenAccent),
                      TextView('直播中', textColor: Colors.white, textSize: 10.w),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 6.w,
                right: 6.w,
                bottom: 3.w,
                child: SizedBox(
                  width: itemW,
                  height: 20.w,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextView(item.username ?? '',
                            textColor: Colors.white, textSize: 10.w),
                      ),
                      Icon(Icons.group, size: 10.w, color: Colors.white),
                      Text(
                          Utils.numFmt(
                              controller.model.value.viewersCount ?? 0),
                          style: kTextStyle(Colors.white, fontsize: 10.w)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ).onTap(() {
          controller.changeLiveHost(item);
        });
      },
      rowSepratorBuilder: (context, index) => SizedBox(height: 8.w),
    );
  }

  Widget _liveAds() {
    final ads = controller.liveAds;
    if (ads.isEmpty) return const SizedBox.shrink();
    final gap = 8.w;
    final itemW = (Get.width - 24.w - 4 * gap) / 5.0;
    return Wrap(
      spacing: gap,
      runSpacing: gap,
      children: ads
          .map(
            (e) => SizedBox(
              width: itemW,
              child: Column(
                children: [
                  ImageView(
                    e.adImage ?? '',
                    borderRadius: BorderRadius.circular(4.w),
                    width: itemW,
                    height: itemW,
                  ),
                  3.verticalSpace,
                  SizedBox(
                    width: itemW,
                    child: TextView(
                      e.adName ?? '',
                      textColor: Colors.black,
                      textSize: 13.sp,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                    ),
                  )
                ],
              ),
            ).onTap(() => kAdjump(e)),
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return controller.obx(
        (_) => VisibilityDetector(
              key: Key(controller.model.value.username ?? ''),
              onVisibilityChanged: (info) {
                final visibleValue = info.visibleFraction;
                if (visibleValue == 0.0) {
                  ///暂停
                  final isLive = Get.isRegistered<LivePlayPageController>() ||
                      Get.isPrepared<LivePlayPageController>();
                  if (isLive) {
                    Get.find<LivePlayPageController>().player?.pause();
                  }
                } else if (visibleValue == 1.0) {
                  Get.find<UserService>().updateAPIUserInfo();
                }
              },
              child: SafeArea(
                top: true,
                bottom: false,
                child: Scaffold(
                  backgroundColor: Colors.white,
                  body: Column(
                    children: [
                      _buildHeader(),
                      _buildLiveBox(),
                      Expanded(
                        child: SizedBox(
                          child: CustomScrollView(
                            slivers: [
                              if (controller.liveAds.isNotEmpty)
                                15.verticalSpace.sliver,
                              if (controller.liveAds.isNotEmpty)
                                Text("热门APP",
                                        style: kTextStyle(Colors.black,
                                            fontsize: 18.w,
                                            weight: FontWeight.bold))
                                    .sliver,
                              if (controller.liveAds.isNotEmpty)
                                15.verticalSpace.sliver,
                              _liveAds().sliver,
                              15.verticalSpace.sliver,
                              Text("热门直播",
                                      style: kTextStyle(Colors.black,
                                          fontsize: 18.w,
                                          weight: FontWeight.bold))
                                  .sliver,
                              10.verticalSpace.sliver,
                              _buildHotList(),
                            ],
                          ),
                        ).marginHorizontal(12.w),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        onLoading: const AvPlayerLoading());
  }
}
