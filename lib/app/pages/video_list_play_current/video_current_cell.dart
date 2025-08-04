import 'package:chigua_app/app/pages/player/views/av_player_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import 'package:media_kit_video/media_kit_video.dart';
import '../../../common/assets/styles.dart';
import '../../../common/components/image_view.dart';
import '../../../common/popups/buy_vip_bottom_sheet.dart';
import '../../../common/utils/enum.dart';
import '../../../common/utils/extension.dart';
import '../../../common/utils/utils.dart';
import '../../model/video_base_model.dart';
import '../../routes/routes.dart';
import '../../../common/utils/color.dart';
import '../discover/video_tag_detail.dart';
import 'play_center_dispatch.dart';
import 'video_buy_discount_row.dart';
import 'package:chigua_app/app/pages/player/views/media_kit_custom_controls.dart'
    as custom;

enum _Mode { normal, discount }

class VideoCurrentCell extends StatelessWidget {
  final VideoBaseModel model;
  final int discountRate;
  final _Mode _mode;
  const VideoCurrentCell({super.key, required this.model})
      : _mode = _Mode.normal,
        discountRate = 100;

  const VideoCurrentCell.discount({
    super.key,
    required this.model,
    required this.discountRate,
  }) : _mode = _Mode.discount;

  _buildVideoRenderView(PlayCenterDispatch dispatcher) {
    const themColor = COLOR.themeSelectedColor;
    final videoH = 180.w;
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
        buildContext: Get.context!,
        hideBack: true,
        viewSize: Size(Get.width, videoH),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
      ),
    );

    return Video(
      key: Key('${dispatcher.currentVideoId}'),
      filterQuality: FilterQuality.none,
      controller: dispatcher.playerVC!,
      controls: (__) => controls,
    );
  }

  _buildPlayer(PlayCenterDispatch dispatcher) {
    final isMe = dispatcher.currentVideoId == model.videoId!;
    if (dispatcher.player == null) return const SizedBox.shrink();
    return Visibility(
      visible: isMe,
      child: dispatcher.playerInitialized
          ? Positioned.fill(child: _buildVideoRenderView(dispatcher))
          : const AvPlayerLoading(),
    );
  }

  //标题
  Widget _buildTitle() {
    return Text(
      model.title ?? '',
      textAlign: TextAlign.left,
      style: kTextStyle(COLOR.black, fontsize: 15.w, weight: FontWeight.w600),
    ).marginHorizontal(16.w).marginOnly(top: 9.w);
  }

  ///描述
  Widget _buildDesc() {
    final watch = Utils.numFmtCh(model.fakeWatchNum ?? 0);
    final fav = Utils.numFmtCh(model.fakeFavorites ?? 0);
    final comment = Utils.numFmtCh(model.commentNum ?? 0);
    final ago = Utils.dateAgoUp(model.updatedAt ?? '');
    final txt = '$watch人看过·$fav人收藏·$comment次评论·$ago';
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            txt,
            style: kTextStyle(COLOR.hexColor("#343636"), fontsize: 11.w),
          ),
        ),
        (model.tags == null || model.tags?.isEmpty == true)
            ? const SizedBox.shrink()
            : Text("#${model.tags![0].tagsTitle}",
                    style:
                        kTextStyle(COLOR.hexColor("#ff0331"), fontsize: 11.w))
                .onTap((_tapTag))
      ],
    ).marginHorizontal(16.w).marginOnly(top: 5.w);
  }

  ///标签
  _tapTag() {
    final tag = model.tags![0];
    Navigator.push(
      Get.context!,
      MaterialPageRoute(
        builder: (context) => DiscoverVideoTagDetail(tagsId: tag.tagsId),
      ),
    );
  }

  _changePlayId(PlayCenterDispatch dispatcher) {
    dispatcher.changePlayerSource(model.videoId!);
  }

  DecorationImage _grdientDecorationImg() {
    return const DecorationImage(
        fit: BoxFit.fill,
        image: AssetImage(AppImagePath.player_gradienet_bg),
        repeat: ImageRepeat.noRepeat);
  }

  //时长
  _duration() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      height: 30.w,
      child: Container(
        decoration: BoxDecoration(image: _grdientDecorationImg()),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              "时长:${Utils.secondsToTime(model.playTime ?? 0)}",
              style: kTextStyle(COLOR.white, fontsize: 11.w),
            ).marginRight(16.w)
          ],
        ),
      ),
    );
  }

  _permissionUI(PlayCenterDispatch vc) {
    if (vc.currentModel == null) {
      return const SizedBox.shrink();
    }
    if (vc.currentModel!.canWatch == true) {
      return const SizedBox.shrink();
    }
    final curentmodel = vc.currentModel!;
    final permission = vc.currentVideoId == model.videoId &&
        curentmodel.videoId == model.videoId &&
        curentmodel.canWatch == false;
    if (!permission) {
      return const SizedBox.shrink();
    }
    final isPay = curentmodel.reasonType == VideoReasonTypeValueEnum.NeedPay;
    final txt = isPay ? '预览视频,高请完整版请购买后进行观看' : '预览视频,高请完整版请开通会员后进行观看';

    final txtxW = Text(
      txt,
      textAlign: TextAlign.left,
      style: kTextStyle(COLOR.white, fontsize: 11.w, weight: FontWeight.w600),
    );

    final priceTxt = isPay ? '${curentmodel.priceText}金币购买' : '开通会员';

    final priceColor = isPay ? COLOR.hexColor("#c06901") : COLOR.black;
    final btn = Container(
      width: 84.w,
      height: 22.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage(AppImagePath.player_open_vip_bg_cell),
            repeat: ImageRepeat.noRepeat),
      ),
      alignment: Alignment.center,
      child: Text(
        priceTxt,
        style: kTextStyle(priceColor, fontsize: 11.w, weight: FontWeight.bold),
      ),
    );
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      height: 36.w,
      child: Container(
        decoration: BoxDecoration(image: _grdientDecorationImg()),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            txtxW,
            btn,
          ],
        ),
      ).marginHorizontal(16.w).onTap(() => _permissionTapAction(vc)),
    );
  }

  _permissionTapAction(PlayCenterDispatch dispatcher) {
    final curentmodel = dispatcher.currentModel!;
    final isPay = curentmodel.reasonType == VideoReasonTypeValueEnum.NeedPay;
    if (isPay) {
      dispatcher.buyAction();
      return;
    }
    BuyVipBottomSheet().show();
  }

  _playBtn(PlayCenterDispatch dispatcher) {
    return Center(
      child: SizedBox(
        width: 88.w,
        height: 88.w,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              AppImagePath.home_play,
              width: 44.w,
              height: 44.w,
            )
          ],
        ),
      ).onTap(() => _changePlayId(dispatcher)),
    );
  }

  _jump2PlayInside() {
    if (model.videoId == null) {
      return;
    }
    Get.toPlayVideo(videoId: model.videoId!);
  }

  String getVideoAccessImagePath() {
    final videoAccessLevel = model.videoType ?? 0;
    if (videoAccessLevel == VideoTypeValueEnum.Commmon) {
      return AppImagePath.video_access_level_free;
    }
    if (videoAccessLevel == VideoTypeValueEnum.VIP) {
      return AppImagePath.video_access_level_vip;
    }
    if (videoAccessLevel == VideoTypeValueEnum.Pay) {
      return AppImagePath.video_access_level_paid;
    }
    return "";
  }

  ///视频类型
  Widget _videoType() {
    return Positioned(
      left: 16.w,
      top: 10.w,
      width: 40.w,
      height: 20.w,
      child: Image.asset(
        getVideoAccessImagePath(),
        fit: BoxFit.fill,
        width: 40.w,
        height: 20.w,
      ),
    );
  }

  bool get showDesc => _mode != _Mode.discount;
  bool get showDiscount => _mode == _Mode.discount;

  @override
  Widget build(BuildContext context) {
    final dispatcher = Get.find<PlayCenterDispatch>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListenableBuilder(
          listenable: dispatcher,
          builder: (context, child) {
            return SizedBox(
              height: 206.w,
              width: Get.width,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // 封面
                  ImageView(
                    model.hCover,
                    fit: BoxFit.fill,
                    width: Get.width,
                    height: 206.w,
                  ),

                  // // 时长.
                  _duration(),
                  // //播放按钮
                  _playBtn(dispatcher),

                  // //播放器页面
                  _buildPlayer(dispatcher),
                  // //权限view
                  _permissionUI(dispatcher),
                  // //类型
                  // _videoType(),
                ],
              ),
            );
          },
        ),
        _buildTitle(),
        if (showDesc) _buildDesc(),
        if (showDiscount) ...[
          SizedBox(height: 3.w),
          VideoBuyDiscountRow(
            model,
            discountRate: discountRate,
          ).baseMarginHorizontal
        ],
      ],
    ).onTap(_jump2PlayInside);
  }
}
