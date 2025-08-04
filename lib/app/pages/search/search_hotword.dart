/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-19 17:08:20
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-05 20:28:31
 * @FilePath: /chigua_app/lib/src/modules/search/search_hotword.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/search/search_hot_model.dart';

import 'package:chigua_app/app/pages/search/search_controller.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchHotWord extends StatefulWidget {
  const SearchHotWord({
    super.key,
  });

  @override
  State<SearchHotWord> createState() => _SearchHotWord();
}

class _SearchHotWord extends State<SearchHotWord> {
  List<SearHotModel> hotTags = [];
  Future fetchAllTags() async {
    final r = await Api.getHotTag(1);
    if (r != null) {
      setState(() {
        hotTags = r;
      });
    }
  }

  @override
  void initState() {
    fetchAllTags();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final searchvc = Get.find<SearchPageController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.only(top: 30.w, bottom: 20.w),
          child: Text(
            '热门标签',
            style: TextStyle(
                color: COLOR.hexColor('#333333'),
                fontSize: 14.w,
                fontWeight: FontWeight.w600),
          ),
        ),
        Wrap(
          spacing: 16.w,
          runSpacing: 16.w,
          alignment: WrapAlignment.start,
          children: hotTags
              .map((e) => GestureDetector(
                    onTap: () {
                      searchvc.addHistory(e.hotTitle!);
                      Get.toNamed(Routes.searchresult, arguments: {
                        'word': e.hotTitle,
                      });
                    },
                    child: Container(
                      height: 30.w,
                      padding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.w),
                      decoration: BoxDecoration(
                          color: COLOR.hexColor('#e1e1e1'),
                          borderRadius: BorderRadius.circular(2.w)),
                      child: Text(
                        '#${e.hotTitle!}',
                        style: TextStyle(
                            color: COLOR.hexColor('#666665'), fontSize: 15.w),
                      ),
                    ),
                  ))
              .toList(),
        )
      ],
    );
  }
}
