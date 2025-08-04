/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-28 17:06:57
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-07 16:37:00
 * @FilePath: /51chigua_app/lib/app/pages/search/search_rank.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/search/search_hot_model.dart';
import 'package:chigua_app/app/pages/search/search_controller.dart';

import 'package:chigua_app/app/routes/routes.dart';

import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchRank extends StatefulWidget {
  const SearchRank({
    super.key,
  });

  @override
  State<SearchRank> createState() => _SearchHotWord();
}

class _SearchHotWord extends State<SearchRank> {
  List<SearHotModel> hotTags = [];
  Future fetchAllTags() async {
    final r = await Api.getHotTag(2);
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
    if (hotTags.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.only(bottom: 20.w),
          child: Text(
            '搜索总榜',
            style: TextStyle(
                color: COLOR.hexColor('#333333'),
                fontSize: 14.w,
                fontWeight: FontWeight.w600),
          ),
        ),
        Container(
          padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.w),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.w),
              image: const DecorationImage(
                  image: AssetImage('assets/search/ic_bg.png'))),
          child: Column(
            children: hotTags.asMap().entries.map((v) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    alignment: Alignment.center,
                    width: 26.w,
                    height: 26.w,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13.w),
                        color: COLOR.hexColor('#f6dcb5')),
                    child: Text(
                      '${v.key + 1}',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 15.w,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(left: 12.w)),
                  Expanded(
                    child: Text(
                      overflow: TextOverflow.ellipsis,
                      '*${v.value.hotTitle}*',
                      style: TextStyle(fontSize: 15.w, color: Colors.black),
                    ),
                  ),
                  Text(
                    '31234564热度',
                    style: TextStyle(
                        color: COLOR.hexColor('#f75159'), fontSize: 15.w),
                  )
                ],
              ).marginOnly(bottom: 30.w).onOpaqueTap(() {
                searchvc.addHistory(v.value.hotTitle!);
                Get.toNamed(Routes.searchresult, arguments: {
                  'word': v.value.hotTitle,
                });
              });
            }).toList(),
          ),
        )
      ],
    );
  }
}
