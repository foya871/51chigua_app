/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-19 14:04:12
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-29 00:07:16
 * @FilePath: /51chigua_app/lib/app/pages/search/search_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:chigua_app/app/pages/search/search_rank.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/common/components/ad_banner/ad_banner.dart';
import 'package:chigua_app/common/utils/enum.dart';
import 'package:chigua_app/common/utils/extension.dart';

import 'package:chigua_app/app/pages/search/search_controller.dart';
import 'package:chigua_app/app/pages/search/search_history.dart';
import 'package:chigua_app/app/pages/search/search_hotword.dart';

import 'package:chigua_app/common/utils/color.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State createState() => _SearchPage();
}

class _SearchPage extends State<SearchPage>
    with SingleTickerProviderStateMixin {
  TextEditingController searchTextController = TextEditingController();
  final searchvc = Get.find<SearchPageController>();

  void handleSearch([String? v]) {
    if (searchTextController.text.isEmpty && v == null) return;
    String word = v ?? searchTextController.text;
    Get.toNamed(Routes.searchresult, arguments: {'word': word});
    searchvc.addHistory(word);
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    searchTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: COLOR.hexColor('#f8f8f8'),
        appBar: AppBar(
          shadowColor: const Color.fromRGBO(0, 0, 0, 0),
          surfaceTintColor: COLOR.hexColor('#f8f8f8'),
          backgroundColor: COLOR.hexColor('#f8f8f8'),
          automaticallyImplyLeading: false,
          title: Flex(
            direction: Axis.horizontal,
            children: [
              IconButton(
                iconSize: 22,
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: COLOR.hexColor('#666'),
                ),
                onPressed: () => Navigator.pop(context),
              ),
              Expanded(
                  child: Container(
                      width: 305.w,
                      height: 36.w,
                      clipBehavior: Clip.hardEdge,
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(right: 20.w),
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.w),
                          color: COLOR.hexColor('#ededed')),
                      child: Flex(
                        direction: Axis.horizontal,
                        children: [
                          Image.asset(
                            'assets/search/ic_search.png',
                            width: 20.w,
                            height: 20.w,
                          ),
                          Expanded(
                              child: TextField(
                            style:
                                TextStyle(color: Colors.black, fontSize: 13.w),
                            controller: searchTextController,
                            onSubmitted: (value) {
                              searchvc.addHistory(value);
                              handleSearch(value);
                            },
                            decoration: InputDecoration(
                                isCollapsed: true,
                                contentPadding: EdgeInsets.only(left: 9.w),
                                hintText: "输入您要搜索的内容",
                                hintStyle: TextStyle(
                                    color: COLOR.hexColor('#908c9b'),
                                    fontSize: 13.w),
                                enabledBorder: const UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Color.fromRGBO(0, 0, 0, 0))),
                                focusedBorder: const UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        color: Color.fromRGBO(0, 0, 0, 0)))),
                          ))
                        ],
                      ))),
              GestureDetector(
                onTap: handleSearch,
                child: Text(
                  '搜索',
                  style: TextStyle(
                      color: COLOR.hexColor('#333333'), fontSize: 16.w),
                ),
              )
            ],
          ),
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.w),
            child: CustomScrollView(
              slivers: [
                const SearchHistory().sliver,
                const SearchHotWord().sliver,
                AdBanner(
                  adress: AdApiType.INSERT_ICON,
                ).marginSymmetric(vertical: 30.w).sliver,
                const SearchRank().sliver,
              ],
            )));
  }
}
