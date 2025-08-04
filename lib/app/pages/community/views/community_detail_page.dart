import 'package:chigua_app/app/model/comment/comment_send_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/ad_banner/top_icon_ad.dart';
import 'package:chigua_app/common/components/base_page/base_loading_widget.dart';
import 'package:chigua_app/common/components/circle_image.dart';
import 'package:chigua_app/common/components/image_upload/image_comm.dart';
import 'package:chigua_app/app/pages/community/controllers/community_detail_page_controller.dart';
import 'package:chigua_app/app/pages/community/views/community_info_cell.dart';
import 'package:chigua_app/app/pages/home/comment_list.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/subscription_renewal/subscription_renewal_view.dart';
import 'package:chigua_app/common/utils/enum.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:chigua_app/common/utils/extension.dart';

import '../../../../common/components/ad_banner/ad_banner.dart';

class CommunityDetailPage extends GetView<CommunityDetailPageController> {
  const CommunityDetailPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(
        color: COLOR.color_666666,
      ),
      title: Row(
        children: [
          Obx(() {
            return Text(
              controller.community.value.nickName ?? '',
              style: TextStyle(
                color: COLOR.color_333333,
                fontSize: 22.w,
                fontWeight: FontWeight.w500,
              ),
            );
          }),
          Visibility(
            maintainSize: false,
            maintainAnimation: true,
            maintainState: true,
            maintainInteractivity: false,
            visible: controller.community.value.blogger == true,
            child: Image.asset(
              AppImagePath.blogger_certification_big,
              width: 18.w,
              height: 18.w,
            ).marginOnly(left: 4.w),
          ),
        ],
      ),
      titleSpacing: 0,
    );
  }

  Widget _buildTitle() {
    return Obx(() {
      return SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              controller.community.value.title ?? '',
              style: TextStyle(
                color: COLOR.color_333333,
                fontSize: 20.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '发布时间：${Utils.dateFmt(controller.community.value.checkAt ?? '', const [
                    'yyyy',
                    '/',
                    'mm',
                    '/',
                    'dd'
                  ])}',
              style: TextStyle(
                color: COLOR.color_343636,
                fontSize: 11.w,
              ),
            ).marginOnly(top: 10.w),
          ],
        ).marginOnly(bottom: 25.w),
      );
    });
  }

  Widget _buildContent() {
    return Obx(() {
      return SliverPadding(
        padding: EdgeInsets.only(bottom: 30.w),
        sliver: SliverList.builder(
            itemCount: controller.communityInfoList.length,
            itemBuilder: (context, index) {
              return CommunityInfoCell(
                data: controller.communityInfoList[index],
                pictures: controller.pictures,
              );
            }),
      );
    });
  }

  Widget _buildComment() {
    return SliverToBoxAdapter(
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                '评论留言',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '（${controller.community.value.commentNum ?? 0}）',
                style: TextStyle(
                  color: COLOR.color_7c7c7c,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Stack(
            alignment: Alignment.topRight,
            children: <Widget>[
              Container(
                width: 368.w,
                height: 36.w,
                clipBehavior: Clip.hardEdge,
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.only(left: 16.w),
                decoration: BoxDecoration(
                    color: COLOR.color_ededed,
                    borderRadius: BorderRadius.circular(18)),
                child: Text(
                  '一起拍砖灌水',
                  style: TextStyle(
                    color: COLOR.color_908c9b,
                    fontSize: 12.w,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Image.asset(
                AppImagePath.home_post,
                height: 36.w,
              ),
            ],
          ).marginOnly(top: 16.w, bottom: 30.w).onOpaqueTap(() {
            controller.focusNode.requestFocus();
          }),
        ],
      ),
    );
  }

  Widget _buildBottom() {
    return ValueListenableBuilder(
      valueListenable: controller.showComm,
      builder: (context, value, child) {
        return Container(
          padding:
              EdgeInsets.only(left: 16.w, top: 14.w, right: 16.w, bottom: 14.w),
          color: COLOR.white,
          child: Row(
            children: <Widget>[
              Visibility(
                visible: value,
                maintainState: true,
                child: SizedBox(
                  width: 36.w,
                  height: 36.w,
                  child: CircleImage(
                    url: controller.us.logo,
                  ),
                ).padding(EdgeInsets.only(left: 6.w, right: 20.w)),
              ),
              Visibility(
                visible: !value,
                maintainState: true,
                child: Container(
                  width: 192.w,
                  height: 36.w,
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                      color: COLOR.color_ededed,
                      borderRadius: BorderRadius.circular(18)),
                  child: Text(
                    '一起拍砖灌水',
                    style: TextStyle(color: COLOR.color_908c9b, fontSize: 12.w),
                  ).marginOnly(left: 16.w),
                ).onOpaqueTap(() {
                  controller.showComm.value = true;
                  controller.focusNode.requestFocus();
                }),
              ),
              Visibility(
                visible: value,
                maintainState: true,
                child: Container(
                  width: 202.w,
                  height: 36.w,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                      color: COLOR.color_ededed,
                      borderRadius: BorderRadius.circular(18.w)),
                  child: ValueListenableBuilder(
                      valueListenable: controller.defaultText,
                      builder: (context, value, child) {
                        return TextField(
                          focusNode: controller.focusNode,
                          maxLines: 1,
                          style: TextStyle(color: Colors.black, fontSize: 13.w),
                          controller: controller.commTextController,
                          onSubmitted: (value) {
                            controller.params.value.content = value;
                            controller.handleComment();
                          },
                          decoration: InputDecoration(
                              contentPadding:
                                  EdgeInsets.only(bottom: 11.w, left: 16.w),
                              hintText: value,
                              hintStyle: TextStyle(
                                  color: COLOR.color_908c9b, fontSize: 12.w),
                              enabledBorder: const UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color.fromRGBO(0, 0, 0, 0))),
                              focusedBorder: const UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color.fromRGBO(0, 0, 0, 0)))),
                        );
                      }),
                ),
              ),
              value
                  ? Expanded(
                      child: Row(
                      children: [
                        ImageComm(
                          limit: 3,
                          success: (v) {
                            controller.params.value.img = v;
                          },
                        ).marginOnly(left: 12.w),
                        Image.asset(
                          AppImagePath.home_send,
                          width: 24.w,
                          height: 24.w,
                        ).onOpaqueTap(() {
                          controller.handleComment();
                        }).marginOnly(left: 12.w),
                      ],
                    ))
                  : Expanded(
                      child: Row(
                      children: [
                        Stack(
                          children: <Widget>[
                            Image.asset(
                              AppImagePath.home_comm,
                              width: 24.w,
                              height: 24.w,
                            ).marginOnly(top: 3.w),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Obx(() {
                                return Visibility(
                                  maintainSize: false,
                                  maintainAnimation: true,
                                  maintainState: true,
                                  maintainInteractivity: false,
                                  visible:
                                      controller.community.value.commentNum! >
                                          0,
                                  child: Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 5.w),
                                    decoration: const BoxDecoration(
                                        image: DecorationImage(
                                            image: AssetImage(
                                                AppImagePath.home_c_bg))),
                                    height: 9.w,
                                    child: Text(
                                      controller.community.value.commentNum! >
                                              99
                                          ? '99+'
                                          : '0',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 6.w),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ],
                        ).marginOnly(left: 20.w),
                        Stack(
                          children: <Widget>[
                            Obx(() {
                              return Image.asset(
                                controller.community.value.isLike == true
                                    ? AppImagePath.home_like_y
                                    : AppImagePath.home_like,
                                width: 24.w,
                                height: 24.w,
                              ).marginOnly(top: 3.w);
                            }),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Obx(() {
                                return Visibility(
                                  maintainSize: false,
                                  maintainAnimation: true,
                                  maintainState: true,
                                  maintainInteractivity: false,
                                  visible:
                                      controller.community.value.fakeLikes! > 0,
                                  child: Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 5.w),
                                    decoration: const BoxDecoration(
                                        image: DecorationImage(
                                            image: AssetImage(
                                                AppImagePath.home_c_bg))),
                                    height: 9.w,
                                    child: Text(
                                      controller.community.value.fakeLikes! > 99
                                          ? '99+'
                                          : '0',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 6.w),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ],
                        ).marginOnly(left: 20.w).onOpaqueTap(() {
                          controller.communityPraise(
                              controller.community.value.dynamicId ?? 0,
                              controller.community.value.isLike!);
                        }),
                        Obx(() {
                          return Image.asset(
                            controller.community.value.isFavorite == true
                                ? AppImagePath.home_sc_y
                                : AppImagePath.home_sc,
                            width: 24.w,
                            height: 24.w,
                          ).marginOnly(left: 20.w).onOpaqueTap(() {
                            controller.communityFavorite(
                                controller.community.value.dynamicId ?? 0,
                                controller.community.value.isFavorite!);
                          });
                        }),
                        Image.asset(
                          AppImagePath.home_share_b,
                          width: 24.w,
                          height: 24.w,
                        ).marginOnly(left: 20.w).onOpaqueTap(() {
                          Get.toNamed(Routes.mine_earn_by_sharing);
                        }),
                      ],
                    )),
            ],
          ),
        );
      },
    );
  }

  Future vipDialog(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 310.w,
            height: 228.w,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.community_dialog_bg),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '此内容需会员用户才可查看',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 69.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Image.asset(
                        AppImagePath.community_dialog_cancel,
                        width: double.infinity,
                        height: 41.w,
                        fit: BoxFit.cover,
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                        Navigator.pop(context);
                      }),
                    ),
                    SizedBox(
                      width: 18.w,
                    ),
                    Expanded(
                      child: Image.asset(
                        AppImagePath.community_dialog_vip,
                        width: double.infinity,
                        height: 41.w,
                        fit: BoxFit.cover,
                      ).onOpaqueTap(() async {
                        Navigator.pop(context);
                        // await Get.to(() => const MembershipCenterPage());
                        await Get.toMembershipCenter(tabIndex: 0);
                        if (controller.us.vipType == 0) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            vipDialog(Get.context!);
                          });
                        }
                      }),
                    ),
                  ],
                ).marginOnly(left: 26.w, top: 50.w, right: 26.w),
              ],
            ),
          ),
        );
      },
    );
  }

  Future subscribeDialog(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 310.w,
            height: 228.w,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.community_dialog_bg),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '应博主要求',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 56.w),
                Text(
                  '此内容需订阅后才可进行查看',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 0.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Image.asset(
                        AppImagePath.community_dialog_cancel,
                        width: double.infinity,
                        height: 41.w,
                        fit: BoxFit.cover,
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                        Navigator.pop(context);
                      }),
                    ),
                    SizedBox(
                      width: 18.w,
                    ),
                    Expanded(
                      child: Image.asset(
                        AppImagePath.community_dialog_subscribe,
                        width: double.infinity,
                        height: 41.w,
                        fit: BoxFit.cover,
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                        Get.bottomSheet(
                          isScrollControlled: true,
                          isDismissible: false,
                          SubscriptionRenewalView(
                            userId: controller.community.value.userId ?? 0,
                            height: 450.w,
                            callBack: (isSuccess) {
                              controller
                                  .getDynamicInfo(controller.dynamicId.value);
                            },
                            closeCallBack: () {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                subscribeDialog(Get.context!);
                              });
                            },
                          ),
                        );
                      }),
                    ),
                  ],
                ).marginOnly(left: 26.w, top: 40.w, right: 26.w),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Stack(
        children: <Widget>[
          Column(
            children: <Widget>[
              Expanded(
                child: CustomScrollView(
                  slivers: <Widget>[
                    _buildTitle(),
                    _buildContent(),
                    const AdBanner(adress: AdApiType.TOP_BANNER)
                        .marginOnly(bottom: 20.w)
                        .sliver,
                    _buildComment(),
                    CommentList(
                      reply: (CommentSendModel v, String nick) {
                        controller.defaultText.value = '回复@$nick';
                        controller.params.value = v;
                        controller.focusNode.requestFocus();
                      },
                      gossipId: controller.dynamicId.value,
                      type: CommentTypeEnumValue.topic,
                    ),
                  ],
                ).marginOnly(left: 16.w, right: 16.w),
              ),
              _buildBottom(),
              Obx(() {
                if (controller.shouldShowDialog.value == 1) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    vipDialog(context);
                  });
                } else if (controller.shouldShowDialog.value == 2) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    subscribeDialog(context);
                  });
                }
                return const SizedBox.shrink();
              }),
            ],
          ).onOpaqueTap(() {
            controller.focusNode.unfocus();
          }),
          Obx(() {
            return controller.community.value.dynamicId == 0
                ? Container(
                    color: Styles.color.bgColor,
                    child: const BaseLoadingWidget(),
                  )
                : const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
