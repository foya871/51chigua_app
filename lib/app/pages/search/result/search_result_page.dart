/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-20 09:55:00
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-08 14:21:07
 * @FilePath: /chigua_app/lib/src/modules/search/search_result_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:chigua_app/app/pages/search/result/search_chigua_result.dart';
import 'package:chigua_app/app/pages/search/result/search_dynamic_result.dart';

import 'package:chigua_app/app/pages/search/search_controller.dart';
import 'package:chigua_app/app/pages/search/result/search_video_result.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchResultPage extends StatefulWidget {
  const SearchResultPage({super.key});

  @override
  State createState() => _SearchResultPage();
}

class _SearchResultPage extends State<SearchResultPage>
    with SingleTickerProviderStateMixin {
  TextEditingController searchTextController = TextEditingController();

  final searchvc = Get.find<SearchPageController>();

  late TabController tabController;
  final _tabs = [
    {
      'name': '视频',
      'type': 1,
    },
    {
      'name': '吃瓜',
      'type': 2,
    },
    {
      'name': '动态',
      'type': 3,
    },
  ];
  var activeTab = 0;

  void handleSearch([String? v]) {
    if (searchTextController.text.isEmpty && v == null) return;
    String words = v ?? searchTextController.text;

    searchvc.addHistory(words);
  }

  @override
  void initState() {
    searchTextController.text = Get.arguments['word'];

    tabController = TabController(
      length: _tabs.length,
      vsync: this,
    )..addListener(() {
        if (tabController.index.toDouble() == tabController.animation?.value) {
          activeTab = tabController.index;
        }
      });
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  initListWidget(type) {
    switch (type) {
      case 1:
        return SearchVideoResult(searchType: type);

      case 2:
        return SearchChiguaResult(
          searchType: type,
        );
      case 3:
        return SearchDynamicResult(searchType: type);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: _tabs.length,
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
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
                              style: TextStyle(
                                  color: Colors.black, fontSize: 13.w),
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
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(kToolbarHeight),
              child: TabBar(
                  tabAlignment: TabAlignment.start,
                  isScrollable: true,
                  labelColor: COLOR.hexColor('#f75159'),
                  unselectedLabelColor: COLOR.hexColor('#666665'),
                  indicatorColor: Colors.transparent,
                  labelStyle:
                      TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
                  unselectedLabelStyle:
                      TextStyle(fontSize: 14.w, fontWeight: FontWeight.w500),
                  dividerColor: Colors.transparent,
                  controller: tabController,
                  tabs: _tabs.map((v) => Tab(text: '${v['name']}')).toList()),
            ),
          ),
          body: TabBarView(
            controller: tabController,
            children: _tabs.map((v) {
              return Container(child: initListWidget(v['type']));
            }).toList(),
          ),
        ));
  }
}
