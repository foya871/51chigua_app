import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/common/components/ad_banner/ad_banner.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/app/pages/community/controllers/community_recommend_page_controller.dart';
import 'package:chigua_app/app/pages/community/views/community_ad_cell.dart';
import 'package:chigua_app/app/pages/community/views/community_list_page.dart';
import 'package:chigua_app/app/pages/community/views/community_release_page.dart';
import 'package:chigua_app/app/pages/community/views/custom_tab_view.dart';
import 'package:chigua_app/app/pages/community/views/hot_topic_horizontal_cell.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityRecommendPage extends StatelessWidget {
  final String? classId;

  CommunityRecommendPage({
    super.key,
    this.classId,
  });

  final controller = Get.put(CommunityRecommendPageController());

  Widget _buildSearch(BuildContext context) {
    return SliverToBoxAdapter(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 278.w,
            height: 36.h,
            decoration: BoxDecoration(
              color: Styles.color.inputBg,
              borderRadius: Styles.borderRadius.xxl,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/search/ic_search.png',
                  width: 18.w,
                ),
                Text(
                  '请输入您要搜索的内容',
                  style: TextStyle(
                    color: Styles.color.dustGrayText,
                    fontSize: Styles.fontSize.s,
                  ),
                ).marginOnly(left: 9.w),
              ],
            ).marginOnly(left: 16.w, top: 8.h, right: 16.w, bottom: 8.h),
          ).onOpaqueTap(() {
            Get.toNamed(Routes.search);
          }),
          Image.asset(
            AppImagePath.community_release,
            width: 76.w,
            height: 36.h,
          ).onOpaqueTap(() {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const CommunityReleasePage()),
            );
          }),
        ],
      ).marginOnly(top: 5.w),
    );
  }

  Widget _buildAd() {
    return Obx(() {
      return controller.ads.isNotEmpty
          ? SliverPadding(
              padding: EdgeInsets.only(top: 30.w),
              sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (_, index) => CommunityAdCell(
                      data: controller.ads[index],
                    ),
                    childCount: controller.ads.length,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    childAspectRatio: 64 / 92,
                  )),
            )
          : const SliverToBoxAdapter(
              child: SizedBox.shrink(),
            );
    });
  }

  Widget _buildTopic() {
    return Obx(() {
      return SliverToBoxAdapter(
        child: Visibility(
            maintainSize: false,
            maintainAnimation: true,
            maintainState: true,
            maintainInteractivity: false,
            visible: classId == '10001' && controller.topics.isNotEmpty,
            child: SizedBox(
              height: 58.w,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemBuilder: (_, index) {
                  return HotTopicHorizontalCell(
                    data: controller.topics[index],
                  );
                },
                itemCount: controller.topics.length,
              ),
            ).marginOnly(top: 8.h)),
      );
    });
  }

  Widget _buildTabBar() {
    return SliverToBoxAdapter(
      child: Row(
        children: <Widget>[
          Expanded(
            child: Obx(() {
              return GestureDetector(
                child: CustomTabView(
                  text: controller.tabs[0].name ?? '',
                  isSelected: controller.selectedIndex.value == 0,
                ),
                onTap: () {
                  controller.setSelectedIndex(0);
                },
              );
            }),
          ),
          SizedBox(width: 8.w),
          Expanded(child: Obx(() {
            return GestureDetector(
              child: CustomTabView(
                text: controller.tabs[1].name ?? '',
                isSelected: controller.selectedIndex.value == 1,
              ),
              onTap: () {
                controller.setSelectedIndex(1);
              },
            );
          })),
          SizedBox(width: 8.w),
          Expanded(child: Obx(() {
            return GestureDetector(
              child: CustomTabView(
                text: controller.tabs[2].name ?? '',
                isSelected: controller.selectedIndex.value == 2,
              ),
              onTap: () {
                controller.setSelectedIndex(2);
              },
            );
          })),
          SizedBox(width: 8.w),
          Expanded(child: Obx(() {
            return GestureDetector(
              child: CustomTabView(
                text: controller.tabs[3].name ?? '',
                isSelected: controller.selectedIndex.value == 3,
              ),
              onTap: () {
                controller.setSelectedIndex(3);
              },
            );
          })),
        ],
      ).marginOnly(top: 16.w, bottom: 16.w),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: [
        CommunityListPage(
          dataType: 1,
          isAttention: classId == '10002',
          isRecommend: classId == '10001',
          topicId: classId,
        ),
        CommunityListPage(
          dataType: 2,
          isAttention: classId == '10002',
          isRecommend: classId == '10001',
          topicId: classId,
        ),
        CommunityListPage(
          dataType: 3,
          isAttention: classId == '10002',
          isRecommend: classId == '10001',
          topicId: classId,
        ),
        CommunityListPage(
          dataType: 4,
          isAttention: classId == '10002',
          isRecommend: classId == '10001',
          topicId: classId,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          _buildSearch(context),
          // _buildAd(),
          const AdBanner(adress: AdApiType.TOP_BANNER)
              .baseMarginHorizontal
              .sliver,
          _buildTopic(),
          _buildTabBar(),
        ];
      },
      body: _buildTabBarView(),
    ).marginOnly(left: 16.w, right: 16.w);
  }
}
