/*
 * @Author: wangdazhuang
 * @Date: 2024-11-05 21:37:17
 * @LastEditTime: 2024-11-08 21:07:34
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/mine/download_records/download_records_page.dart
 */
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/app_bar/app_bar_view.dart';
import 'package:chigua_app/common/utils/m3u8_download/m3u8_download_record.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'download_record_cell.dart';
import 'download_records_page_controller.dart';

class DownloadRecordsPage extends GetView<DownloadRecordsPageController> {
  const DownloadRecordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: const AppBarView(
        titleText: "下载记录",
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return PagedListView<int, M3u8DownloadRecord>(
      pagingController: controller.pagingVideoController,
      builderDelegate: PagedChildBuilderDelegate<M3u8DownloadRecord>(
        noMoreItemsIndicatorBuilder: (_) {
          return const NoMore();
        },
        noItemsFoundIndicatorBuilder: (_) {
          return const NoData();
        },
        itemBuilder: (context, item, index) => Container(
          margin:
              EdgeInsets.only(top: 10.w, left: 16.w, right: 16.w, bottom: 10.w),
          child: DownloadRecordCell(
            record: item,
          ),
        ),
      ),
    );
  }
}
