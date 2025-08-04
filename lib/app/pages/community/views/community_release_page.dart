import 'package:chigua_app/app/pages/community/views/community_release_image_view.dart';
import 'package:chigua_app/app/pages/community/views/topic_list_page.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/app/pages/community/controllers/community_release_page_controller.dart';
import 'package:chigua_app/app/pages/community/views/community_release_text_view.dart';
import 'package:chigua_app/app/pages/community/views/community_release_video_view.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityReleasePage extends StatefulWidget {
  const CommunityReleasePage({super.key});

  @override
  State createState() {
    return _CommunityReleasePageState();
  }
}

class _CommunityReleasePageState extends State<CommunityReleasePage> {
  final controller = Get.put(CommunityReleasePageController());

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.color_666666),
      title: Text(
        "发布动态",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 18.w,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildTopic(BuildContext context) {
    return Obx(() {
      return SliverToBoxAdapter(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              '选择话题',
              style: TextStyle(
                color: COLOR.color_333333,
                fontSize: 16.w,
                fontWeight: FontWeight.w600,
              ),
            ).paddingOnly(top: 5.w, bottom: 5.w),
            Row(
              children: <Widget>[
                Text(
                  controller.topic.value.name != ''
                      ? '#${controller.topic.value.name}'
                      : '',
                  style: TextStyle(
                    color: COLOR.color_ff0331,
                    fontSize: 16.w,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Image.asset(
                  'assets/comics/ic_more.png',
                  width: 7.w,
                ).marginOnly(left: 7.w),
              ],
            ),
          ],
        ).onOpaqueTap(() async {
          final selectedItem = await Navigator.push(context,
              MaterialPageRoute(builder: (context) {
            return TopicListPage(
              topic: controller.topic.value,
            );
          }));

          if (selectedItem != null) {
            controller.setTopic(selectedItem);
          }
        }),
      );
    });
  }

  Widget _buildTitle() {
    return SliverToBoxAdapter(
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                '输入动态标题',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 16.w,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '（最多50个字符）',
                style: TextStyle(
                  color: COLOR.color_b0b0b0,
                  fontSize: 11.w,
                ),
              ).marginOnly(left: 6.w),
            ],
          ),
          TextField(
            focusNode: controller.focusNode,
            controller: controller.textEditingController,
            maxLength: controller.maxLength,
            maxLines: null,
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(top: 10.w, bottom: 10.w),
              hintText: '请输入标题文字',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_b0b0b0,
                fontSize: 14.w,
              ),
              enabledBorder: UnderlineInputBorder(
                  borderSide:
                      BorderSide(color: COLOR.color_40b0b0b0, width: 1.w)),
              focusedBorder: UnderlineInputBorder(
                  borderSide:
                      BorderSide(color: COLOR.color_40b0b0b0, width: 1.w)),
            ),
            onChanged: (text) {
              controller.communityRelease.value.title = text;
            },
          ),
          // const CommunityReleaseView(),
        ],
      ).marginOnly(top: 20.w),
    );
  }

  Widget _buildSubscribe() {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '设置为订阅帖',
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 16.w,
              fontWeight: FontWeight.w600,
            ),
          ).marginOnly(bottom: 16.w),
          Obx(() {
            return ListView.builder(
              itemCount: controller.communitySubscribeList.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      '${controller.communitySubscribeList[index].title}',
                      style: TextStyle(
                        color: controller
                                    .communitySubscribeList[index].isSelected ==
                                true
                            ? COLOR.color_ff0331
                            : COLOR.color_959595,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Image.asset(
                      controller.communitySubscribeList[index].isSelected ==
                              true
                          ? AppImagePath.community_check_selected
                          : AppImagePath.community_check_default,
                      width: 24.w,
                      height: 24.w,
                    ),
                  ],
                ).marginOnly(bottom: 24.w).onOpaqueTap(() {
                  controller.getCheck(index);
                });
              },
            );
          }),
        ],
      ).marginOnly(top: 24.w),
    );
  }

  Widget _buildImage(BuildContext context) {
    return SliverToBoxAdapter(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Expanded(
            child: Image.asset(
              AppImagePath.community_release_text,
              width: (MediaQuery.of(context).size.width - 40.w) / 3,
              height: 70.w,
            ).onOpaqueTap(() {
              controller.addContent(0);
            }),
          ),
          SizedBox(width: 5.w),
          Expanded(
            child: Image.asset(
              AppImagePath.community_release_image,
              width: (MediaQuery.of(context).size.width - 40) / 3,
              height: 70.w,
            ).onOpaqueTap(() {
              controller.addContent(1);
            }),
          ),
          SizedBox(width: 5.w),
          Expanded(
            child: Image.asset(
              AppImagePath.community_release_video,
              width: (MediaQuery.of(context).size.width - 40) / 3,
              height: 70.w,
            ).onOpaqueTap(() {
              controller.addContent(2);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Obx(() {
      return SliverPadding(
        padding: EdgeInsets.only(bottom: 250.w),
        sliver: SliverList.builder(
          itemCount: controller.communityReleaseContentList.length,
          itemBuilder: (context, index) {
            final item = controller.communityReleaseContentList[index];
            return controller.communityReleaseContentList[index].type == 0
                ? CommunityReleaseTextView(
                    controller: controller,
                    model: item,
                  )
                : controller.communityReleaseContentList[index].type == 1
                    ? CommunityReleaseImageView(
                        controller: controller,
                        model: item,
                      )
                    : CommunityReleaseVideoView(
                        controller: controller,
                      );
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    Get.delete<CommunityReleasePageController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
          child: Flex(
        direction: Axis.vertical,
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: <Widget>[
                _buildTopic(context),
                _buildTitle(),
                _buildSubscribe(),
                _buildImage(context),
                _buildContent(),
              ],
            ).marginOnly(left: 16.w, right: 16.w),
          ),
          Image.asset(
            AppImagePath.community_release_big,
            width: double.infinity,
            height: 46.w,
          )
              .marginOnly(left: 16.w, bottom: 45.w, right: 16.w)
              .onOpaqueTap(() async {
            await controller.release();
          }),
        ],
      )).onOpaqueTap(() {
        FocusManager.instance.primaryFocus?.unfocus();
      }),
    );
  }
}
