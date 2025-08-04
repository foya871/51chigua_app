import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/base_page/base_loading_widget.dart';
import 'package:chigua_app/common/components/circle_image.dart';
import 'package:chigua_app/common/components/easy_toast.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/app/model/user/user_info_model.dart';
import 'package:chigua_app/app/pages/community/controllers/blogger_detail_page_controller.dart';
import 'package:chigua_app/app/pages/community/views/community_person_cell.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/subscription_renewal/subscription_renewal_view.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:get/get.dart';

class BloggerDetailPage extends GetView<BloggerDetailPageController> {
  BloggerDetailPage({super.key});

  final us = Get.find<UserService>();

  UserInfo get user => us.user;

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      leading: IconButton(
        iconSize: 22,
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.color_666666,
        ),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildTopView(BuildContext context) {
    return Obx(() {
      return SliverToBoxAdapter(
        child: Column(
          children: <Widget>[
            Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    CircleImage.network(
                      controller.userInfo.value.logo,
                      size: 80.w,
                    ),
                    Expanded(
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          controller.userInfo.value.nickName ?? '',
                          style: TextStyle(
                            fontSize: 22.w,
                            color: COLOR.color_333333,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              controller.userInfo.value.isAuthentication == true
                                  ? '认证：51吃瓜原创博主'
                                  : '未认证',
                              style: TextStyle(
                                fontSize: 13.w,
                                color: COLOR.color_acacb8,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Visibility(
                              maintainSize: false,
                              maintainAnimation: true,
                              maintainState: true,
                              maintainInteractivity: false,
                              visible:
                                  controller.userInfo.value.isAuthentication ==
                                      true,
                              child: Image.asset(
                                AppImagePath.blogger_certification,
                                width: 10.w,
                                height: 10.w,
                              ).marginOnly(left: 8.w, top: 3.w),
                            ),
                          ],
                        ).marginOnly(top: 7.w),
                      ],
                    ).marginOnly(left: 14.w)),
                  ],
                ),
                Row(
                  children: <Widget>[
                    Expanded(
                        child: Column(
                      children: <Widget>[
                        Text(
                          '${controller.userInfo.value.bu ?? 0}',
                          style: TextStyle(
                            fontSize: 20.w,
                            color: COLOR.color_333333,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '粉丝',
                          style: TextStyle(
                            fontSize: 14.w,
                            color: COLOR.color_acacb9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    )),
                    Container(
                      width: 1,
                      height: 20,
                      color: COLOR.color_e7e7e7,
                    ),
                    Expanded(
                        child: Column(
                      children: <Widget>[
                        Text(
                          '${controller.userInfo.value.likedNum ?? 0}',
                          style: TextStyle(
                            fontSize: 20.w,
                            color: COLOR.color_333333,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '点赞',
                          style: TextStyle(
                            fontSize: 14.w,
                            color: COLOR.color_acacb9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    )),
                    Container(
                      width: 1,
                      height: 20,
                      color: COLOR.color_e7e7e7,
                    ),
                    Expanded(
                        child: Column(
                      children: <Widget>[
                        Text(
                          '${controller.userInfo.value.subscribeNum ?? 0}',
                          style: TextStyle(
                            fontSize: 20.w,
                            color: COLOR.color_333333,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '订阅',
                          style: TextStyle(
                            fontSize: 14.w,
                            color: COLOR.color_acacb9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    )),
                    Container(
                      width: 1,
                      height: 20,
                      color: COLOR.color_e7e7e7,
                    ),
                    Expanded(
                        child: Column(
                      children: <Widget>[
                        Text(
                          '${controller.userInfo.value.worksScore ?? 0}',
                          style: TextStyle(
                            fontSize: 20.w,
                            color: COLOR.color_f78203,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '作品评分',
                          style: TextStyle(
                            fontSize: 14.w,
                            color: COLOR.color_acacb9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    )),
                  ],
                ).marginOnly(top: 20.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Visibility(
                      maintainSize: false,
                      maintainAnimation: true,
                      maintainState: true,
                      maintainInteractivity: false,
                      visible: user.userId != controller.userInfo.value.userId,
                      child: Image.asset(
                        controller.userInfo.value.attentionHe == true
                            ? AppImagePath.blogger_attention_selected
                            : AppImagePath.blogger_attention_default,
                        width: 142.w,
                        height: 42.w,
                      ).onOpaqueTap(() async {
                        await controller.attention();
                      }),
                    ),
                    Image.asset(
                      controller.userInfo.value.subscribeWorkNum! > 0
                          ? AppImagePath.blogger_subscription_selected
                          : AppImagePath.blogger_subscription_default,
                      width: 142.w,
                      height: 42.w,
                    ).onOpaqueTap(() {
                      if (controller.userInfo.value.subscribeWorkNum! > 0) {
                        Get.bottomSheet(
                          isScrollControlled: true,
                          SubscriptionRenewalView(
                            userId: controller.userInfo.value.userId ?? 0,
                            height: 450.w,
                          ),
                        );
                      } else {
                        EasyToast.show('无订阅内容');
                      }
                    }),
                  ],
                ).marginOnly(left: 14.w, top: 28.w, right: 14.w),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: COLOR.color_ffebd6,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Text(
                                '作品评分',
                                style: TextStyle(
                                  fontSize: 18.w,
                                  color: COLOR.color_333333,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Image.asset(
                                controller.score01.value == true
                                    ? AppImagePath.community_score_selected
                                    : AppImagePath.community_score_default,
                                width: 20.w,
                                height: 19.w,
                              ).marginOnly(left: 8.w).onOpaqueTap(() {
                                controller.setScore(1);
                              }),
                              Image.asset(
                                controller.score02.value == true
                                    ? AppImagePath.community_score_selected
                                    : AppImagePath.community_score_default,
                                width: 20.w,
                                height: 19.w,
                              ).marginOnly(left: 12.w).onOpaqueTap(() {
                                controller.setScore(2);
                              }),
                              Image.asset(
                                controller.score03.value == true
                                    ? AppImagePath.community_score_selected
                                    : AppImagePath.community_score_default,
                                width: 20.w,
                                height: 19.w,
                              ).marginOnly(left: 12.w).onOpaqueTap(() {
                                controller.setScore(3);
                              }),
                              Image.asset(
                                controller.score04.value == true
                                    ? AppImagePath.community_score_selected
                                    : AppImagePath.community_score_default,
                                width: 20.w,
                                height: 19.w,
                              ).marginOnly(left: 12.w).onOpaqueTap(() {
                                controller.setScore(4);
                              }),
                              Image.asset(
                                controller.score05.value == true
                                    ? AppImagePath.community_score_selected
                                    : AppImagePath.community_score_default,
                                width: 20.w,
                                height: 19.w,
                              ).marginOnly(left: 12.w).onOpaqueTap(() {
                                controller.setScore(5);
                              }),
                              Text(
                                '${controller.score}分',
                                style: TextStyle(
                                  fontSize: 13.w,
                                  color: COLOR.color_8c8c8c,
                                ),
                              ).marginOnly(left: 12.w),
                            ],
                          ),
                          Text(
                            '仅订阅用户或购买作品用户可评分',
                            style: TextStyle(
                              fontSize: 13.w,
                              color: COLOR.color_8c8c8c,
                            ),
                          ).marginOnly(top: 17.w),
                        ],
                      ),
                      Image.asset(
                        AppImagePath.community_confirm,
                        width: 57.w,
                        height: 28.w,
                      ).onOpaqueTap(() async {
                        if (controller.userInfo.value.subscribeHe == true) {
                          await controller.bloggerScore(
                              controller.score.value, controller.userId.value);
                        } else {
                          EasyToast.show('未订阅作品不能进行评分');
                        }
                      }),
                    ],
                  ).marginOnly(left: 15.w, top: 7.w, right: 15.w, bottom: 7.w),
                ).marginOnly(top: 28.w, bottom: 18.w),
              ],
            ).marginOnly(left: 16.w, top: 16.w, right: 16.w),
            Container(
              height: 8.w,
              color: COLOR.color_f1f5fd,
            ),
            Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Obx(() {
                      return Text(
                        'Ta发布了${controller.userInfo.value.dynNum}篇贴文',
                        style: TextStyle(
                          fontSize: 18.w,
                          color: COLOR.color_333333,
                          fontWeight: FontWeight.w500,
                        ),
                      );
                    }),
                    Row(
                      children: <Widget>[
                        Obx(() {
                          return Text(
                            controller.selectedIndex.value == 0
                                ? '最新'
                                : controller.selectedIndex.value == 1
                                    ? '免费'
                                    : '订阅',
                            style: TextStyle(
                              fontSize: 15.w,
                              color: COLOR.color_6a6a6a,
                            ),
                          );
                        }),
                        Image.asset(
                          AppImagePath.community_arrow,
                          width: 12.w,
                          height: 8.w,
                        ).marginOnly(left: 8.w),
                      ],
                    ).onOpaqueTap(() {
                      RenderBox renderBox =
                          context.findRenderObject() as RenderBox;
                      Offset offset = renderBox.localToGlobal(Offset.zero);
                      _showPopup(context, offset);
                    }),
                  ],
                ),
                Divider(
                  height: 1.w,
                  color: COLOR.color_f0f0f0,
                ).marginOnly(top: 16.w),
              ],
            ).marginOnly(left: 16.w, top: 16.w, right: 16.w),
          ],
        ),
      );
    });
  }

  OverlayEntry? _overlayEntry;
  bool _isOverlayVisible = false;

  void _showPopup(BuildContext context, Offset offset) {
    if (_isOverlayVisible) return;
    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          GestureDetector(
            onTap: () {
              _removeOverlay();
            },
          ),
          Positioned(
            right: offset.dx + 15,
            top: offset.dy + 341,
            child: Material(
              child: Container(
                width: 84.w,
                decoration: BoxDecoration(
                  color: COLOR.color_ececec,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 14.w),
                    Obx(() {
                      return Container(
                        width: double.infinity,
                        height: 24.w,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              controller.selectedIndex.value == 0
                                  ? AppImagePath.community_popup_window_selected
                                  : AppImagePath.community_transparent,
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '最新',
                            style: TextStyle(
                              fontSize: 10.w,
                              color: COLOR.color_333333,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        controller.refreshData(0);
                        _removeOverlay();
                      });
                    }),
                    SizedBox(height: 8.w),
                    Obx(() {
                      return Container(
                        width: double.infinity,
                        height: 24.w,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              controller.selectedIndex.value == 1
                                  ? AppImagePath.community_popup_window_selected
                                  : AppImagePath.community_transparent,
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '免费',
                            style: TextStyle(
                              fontSize: 10.w,
                              color: COLOR.color_333333,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        controller.refreshData(1);
                        _removeOverlay();
                      });
                    }),
                    SizedBox(height: 8.w),
                    Obx(() {
                      return Container(
                        width: double.infinity,
                        height: 24.w,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              controller.selectedIndex.value == 2
                                  ? AppImagePath.community_popup_window_selected
                                  : AppImagePath.community_transparent,
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '订阅',
                            style: TextStyle(
                              fontSize: 10.w,
                              color: COLOR.color_333333,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        controller.refreshData(2);
                        _removeOverlay();
                      });
                    }),
                    SizedBox(height: 14.w),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    _isOverlayVisible = true;
  }

  void _removeOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
      _isOverlayVisible = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
    ));

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (_overlayEntry != null) {
            _removeOverlay();
          }
          return true;
        },
        child: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              _buildTopView(context),
            ];
          },
          body: EasyRefresh(
            onRefresh: () async {
              return controller.onRefresh();
            },
            onLoad: () async {
              return controller.onLoad();
            },
            child: Obx(() {
              return controller.shouldShowDialog.value != true
                  ? ListView.builder(
                      itemCount: controller.communityList.isNotEmpty
                          ? controller.communityList.length
                          : 1,
                      itemBuilder: (context, index) {
                        if (controller.communityList.isNotEmpty) {
                          return CommunityPersonCell(
                            data: controller.communityList[index],
                          );
                        } else {
                          return const NoData().marginOnly(top: 100.w);
                        }
                      })
                  : const BaseLoadingWidget();
            }),
          ),
        ),
      ),
    );
  }
}
