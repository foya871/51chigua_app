/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-24 09:02:43
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-07 10:27:19
 * @FilePath: /chigua_app/lib/src/views/search/search_history.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/pages/search/search_controller.dart';

import 'package:chigua_app/app/routes/routes.dart';

import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchHistory extends StatefulWidget {
  const SearchHistory({
    super.key,
  });

  @override
  State<SearchHistory> createState() => _SearchHistory();
}

class _SearchHistory extends State<SearchHistory> {
  final searchvc = Get.find<SearchPageController>();

  void handleClear() {
    searchvc.clearHistory();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: EdgeInsets.only(top: 20.w)),
        Flex(
          direction: Axis.horizontal,
          children: [
            Expanded(
                child: Text(
              '历史记录',
              style: TextStyle(
                  color: COLOR.hexColor('#333333'),
                  fontSize: 14.w,
                  fontWeight: FontWeight.w600),
            )),
            GestureDetector(
              onTap: handleClear,
              child: Text(
                '清除记录',
                style:
                    TextStyle(color: COLOR.hexColor('#666665'), fontSize: 14.w),
              ),
            )
          ],
        ),
        Padding(padding: EdgeInsets.only(bottom: 20.w)),
        Obx(() {
          return Wrap(
            spacing: 16.w,
            runSpacing: 16.w,
            alignment: WrapAlignment.start,
            children: searchvc.history
                .map(
                  (e) => Container(
                    height: 30.w,
                    padding:
                        EdgeInsets.symmetric(horizontal: 15.w, vertical: 6.w),
                    decoration: BoxDecoration(
                        color: COLOR.hexColor('#e1e1e1'),
                        borderRadius: BorderRadius.circular(2.w)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '*$e*',
                          style: TextStyle(
                              color: COLOR.hexColor('#666666'), fontSize: 12.w),
                        ).onOpaqueTap(() {
                          searchvc.addHistory(e);
                          Get.toNamed(Routes.searchresult,
                              arguments: {'word': e});
                        }),
                        Container(
                          width: 1.w,
                          height: 18.w,
                          margin: EdgeInsets.symmetric(horizontal: 13.w),
                          color: COLOR.hexColor('#acacb8'),
                        ),
                        Icon(
                          Icons.clear,
                          color: COLOR.hexColor('#999'),
                          size: 20,
                        ).onOpaqueTap(() {
                          searchvc.clearHistoryOne(e);
                        }).paddingBottom(3.w),
                      ],
                    ),
                  ),
                )
                .toList(),
          );
        })
      ],
    );
  }
}
