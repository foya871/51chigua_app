/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 16:54:35
 * @LastEditTime: 2024-11-07 19:31:30
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/video_list_play_current/video_list_play_current_page.dart
 */
import 'package:chigua_app/app/pages/video_list_play_current/video_current_cell.dart';
import 'package:chigua_app/app/pages/video_list_play_current/video_list_data_source_controller.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VideoListPlayCurrentPage extends GetView<VideoListDataSourceController> {
  const VideoListPlayCurrentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('当前列表点哪个播哪个'),
      ),
      body: BaseRefreshWidget(controller,
          child: GetBuilder<VideoListDataSourceController>(
        builder: (controller) {
          return ListView.separated(
            itemCount: controller.items.length,
            itemBuilder: (context, index) {
              final item = controller.items[index];
              return VideoCurrentCell(model: item);
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 15.w);
            },
          );
        },
      )),
    );
  }
}
