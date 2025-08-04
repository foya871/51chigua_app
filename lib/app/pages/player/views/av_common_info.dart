import 'package:chigua_app/app/pages/player/views/av_ads_box.dart';
import 'package:chigua_app/app/pages/player/views/av_btns_box.dart';
import 'package:chigua_app/app/pages/player/views/av_discount_ad.dart';
import 'package:chigua_app/app/pages/player/views/av_tags_box.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/common_permission_toast.dart';
import 'package:chigua_app/common/components/video_item_view.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/app/pages/player/controllers/video_play_controller.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../common/components/grid_view/heighted_grid_view.dart';
import '../../../../common/utils/utils.dart';
import 'av_change_line_pop.dart';

class AvCommonInfo extends StatelessWidget {
  final VideoPlayController vc;
  const AvCommonInfo({super.key, required this.vc});

  ///视频标题
  _buildVideoTitle() {
    return Text(
      vc.video.value.title ?? '',
      maxLines: 2,
      textAlign: TextAlign.left,
      style: TextStyle(
        color: COLOR.hexColor("#333"),
        fontSize: 16.w,
        fontWeight: FontWeight.w600,
        overflow: TextOverflow.ellipsis,
      ),
    ).paddingOnly(top: 8.w);
  }

  ///描述
  _buildDesc() {
    return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
      Expanded(
        child: Text(
          '${Utils.numFmtCh(vc.video.value.fakeWatchNum ?? 0)}人看过·${Utils.numFmtCh(vc.video.value.fakeFavorites ?? 0)}人收藏·${Utils.numFmtCh(vc.video.value.commentNum ?? 0)}次评论',
          style: kTextStyle(COLOR.hexColor("#343636"), fontsize: 11.w),
        ),
      ),
      SizedBox(
        width: 75.w,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              AppImagePath.player_choose_line,
              width: 14.w,
              height: 12.w,
            ),
            Text(
              vc.video.value.cdnRes?.line ?? '',
              style: kTextStyle(COLOR.hexColor("#252525"), fontsize: 11.w),
            )
          ],
        ),
      ).onOpaqueTap(() {
        final user = Get.find<UserService>().user;
        final acc = user.account ?? '';
        final isVip = Get.find<UserService>().isVIP;
        if (!isVip && acc.isEmpty) {
          permissionToast(Get.context!,
              title: '温馨提示',
              desc: '您还未注册绑定账号!',
              info: '请前往绑定!',
              oktitle: '确定',
              okAction: () => Get.toNamed(Routes.mine_register_login));
          return;
        }
        Get.bottomSheet(const AvChangeLinePop());
      })
    ]).marginSymmetric(vertical: 16.w);
  }

  _tapSerialId(int id) => vc.fetchVideoDetailByVideoId(id);

  /// 相关剧集
  _buildSerialIds() {
    final ids = vc.video.value.videoSerialIds;
    if (ids == null || ids.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('选集',
            textAlign: TextAlign.left,
            style: kTextStyle(COLOR.color_333333,
                fontsize: 15.w, weight: FontWeight.w600)),
        SizedBox(
          width: double.infinity,
          child: Wrap(
            runSpacing: 10.w,
            alignment: WrapAlignment.start,
            spacing: 10.w,
            children: ids.map((e) {
              final index = ids.indexOf(e);
              final currentId = vc.video.value.videoId!;
              final isSelected = currentId == e;
              final selectBgColor =
                  COLOR.hexColor(isSelected ? '#fdeeef' : '#ededed');
              return Container(
                width: 109.w,
                height: 35.w,
                decoration: BoxDecoration(
                  color: selectBgColor,
                  borderRadius: BorderRadius.circular(4.w),
                ),
                child: Stack(
                  children: [
                    Align(
                      child: Text(
                        '${index + 1}',
                        style: kTextStyle(COLOR.black,
                            fontsize: 14.w, weight: FontWeight.w600),
                      ),
                    ),
                    isSelected
                        ? Positioned(
                            left: 2.w,
                            bottom: 2.w,
                            child: Image.asset(
                              AppImagePath.player_serial,
                              width: 10.w,
                              height: 7.w,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ],
                ),
              ).onOpaqueTap(() {
                _tapSerialId(e);
              });
            }).toList(),
          ),
        ).marginOnly(top: 5.w),
      ],
    ).marginSymmetric(vertical: 8.w);
  }

  ///猜你喜欢

  _buildGuessLikeTitle() {
    return SliverToBoxAdapter(
      child: Text(
        '同类精品',
        style: kTextStyle(
          COLOR.color_333333,
          fontsize: 15.w,
          weight: FontWeight.w600,
        ),
      ).marginHorizontal(16.w).marginVertical(10.w),
    );
  }

  _buildGuessLikeList() {
    return HeightedGridView.sliver(
      crossAxisCount: 1,
      itemCount: vc.guessLikeItems.length,
      itemBuilder: (_, index) {
        final item = vc.guessLikeItems[index];
        return VideoItemView(
          model: item,
        ).onOpaqueTap(() => vc.fetchVideoDetailByVideoId(item.videoId!));
      },
      rowSepratorBuilder: (context, index) => SizedBox(height: 10.w),
    ).sliverPaddingHorizontal(16.w);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        12.verticalSpace.sliver,
        Image.asset(
          AppImagePath.unbox_bg,
          width: 1.sw,
          height: 36.w,
        ).onTap(() => Get.toUnboxPage()).sliver,
        10.verticalSpace.sliver,
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AvDiscountAd(vc: vc),
              _buildSerialIds(),
              _buildVideoTitle(),
              _buildDesc(),
              AvTagsBox(vc: vc),
              AvBtnsBox(vc: vc),
              AvAdsBox(vc: vc),
            ],
          ).paddingSymmetric(horizontal: 16.w),
        ),
        _buildGuessLikeTitle(),
        _buildGuessLikeList(),
      ],
    );
  }
}
