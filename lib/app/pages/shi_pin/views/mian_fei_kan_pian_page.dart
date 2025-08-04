/*
 * @Author: wangdazhuang
 * @Date: 2024-11-19 22:04:05
 * @LastEditTime: 2024-11-21 11:52:39
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/shi_pin/views/mian_fei_kan_pian_page.dart
 */
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../common/components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../common/components/circle_image.dart';
import '../../../../common/components/no_more/no_data_sliver_list.dart';
import '../../../../common/components/video_item_view.dart';
import '../../../../common/utils/extension.dart';
import '../../../services/user_service.dart';
import '../controllers/mian_fei_kan_pian_page_controller.dart';

class MianFeiKanPianPage extends GetView<MianFeiKanPianPageController> {
  const MianFeiKanPianPage({super.key});

  AppBar _buildAppBar() => AppBar(title: const Text('免费看片'));

  Widget _buildProfileRow() {
    final userService = Get.find<UserService>();
    return Container(
      height: 84.w,
      color: const Color(0xfffdeeef),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Obx(() => CircleImage.network(userService.user.logo, size: 47.w)),
          SizedBox(width: 8.w),
          Text('您今日剩余免费观看次数：',
              textAlign: TextAlign.left,
              style: TextStyle(
                  fontSize: Styles.fontSize.sm,
                  color: Styles.color.greyBlackText)),
          Obx(() {
            final freeCount = userService.user.freeWatches == -1
                ? 9999
                : (userService.user.freeWatches ?? 0) -
                    (userService.user.watched ?? 0);
            return Expanded(
              child: Text(
                '$freeCount',
                style: TextStyle(
                  fontSize: Styles.fontSize.m,
                  color: const Color(0xfffe0036),
                ),
              ),
            );
          }),
          Image.asset(AppImagePath.shi_pin_ling_geng_duo,
                  width: 84.w, height: 22.w)
              .onTap(() => Get.toNamed(Routes.meiRiFuLi))
        ],
      ),
    );
  }

  Widget _buildSliverVideos() {
    return Obx(
      () => NoDataSliverList.separated(
        itemCount: controller.data.length,
        itemBuilder: (ctx, i) =>
            VideoItemView(model: controller.data[i]).onTap(() {
          Get.toPlayVideo(videoId: controller.data[i].videoId ?? 0);
        }),
        separatorBuilder: (ctx, i) => SizedBox(height: 8.w),
        noData: controller.dataInited,
      ),
    );
  }

  Widget _buildBody() {
    return CustomScrollView(
      slivers: [
        _buildProfileRow().sliver,
        SizedBox(height: 12.w).sliver,
        _buildSliverVideos(),
      ],
    ).baseMarginLtr;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: BaseRefreshSimpleWidget(controller, child: _buildBody()),
    );
  }
}
