/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-21 15:00:18
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-19 10:45:06
 * @FilePath: /chigua_app/lib/src/views/main/views/tabs/home_tab.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:chigua_app/app/model/chigua/chigua_classify.dart';
import 'package:chigua_app/app/pages/home/news_type2.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/short_widget/search_entry_cell.dart';
import 'package:chigua_app/common/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:chigua_app/common/http/api_service.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/app/pages/home/news_type1.dart';
import 'package:get/get.dart';

class BottomTab1 extends StatefulWidget {
  const BottomTab1({super.key});

  @override
  State createState() => _BottomTab1();
}

class _BottomTab1 extends State<BottomTab1>
    with SingleTickerProviderStateMixin {
  List<ChiguaClassify> _tabs = [];
  bool _inited = false;
  late TabController tabController;
  Future initdata() async {
    final classifys = await httpInstance.get<ChiguaClassify>(
        url: 'gossip/classify/list', complete: ChiguaClassify.fromJson);
    if (classifys != null) {
      setState(() {
        _tabs = classifys;
        tabController =
            TabController(length: _tabs.length, vsync: this, initialIndex: 1);
        _inited = true;
      });
    }
  }

  @override
  void initState() {
    initdata();
    super.initState();
  }

  @override
  void dispose() {
    if (_inited) {
      tabController.dispose();
    }
    super.dispose();
  }

  Widget buildTabbar(BuildContext context) {
    final indicatorColor = Styles.color.primary;
    final fontSize = Styles.fontSize.sm;
    final unselectedColor = Styles.color.greyBlackText;
    final selectedStyle = TextStyle(
      color: COLOR.hexColor('#333'),
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: fontSize,
    );
    return SizedBox(
      width: 400.w,
      child: Stack(
        children: [
          TabBar(
              controller: tabController,
              tabAlignment: TabAlignment.start,
              labelStyle: selectedStyle,
              unselectedLabelStyle: unselectedStyle,
              isScrollable: true,
              dividerHeight: 0,
              indicator: EasyFixedIndicator(
                color: indicatorColor,
                width: 28.w,
                height: 3.w,
              ),
              indicatorPadding: EdgeInsets.only(bottom: 6.w),
              labelColor: COLOR.hexColor('#333'),
              indicatorWeight: 1,
              padding: EdgeInsets.only(right: 40.w),
              labelPadding: EdgeInsets.only(right: 20.w),
              tabs: _tabs.map((v) => Tab(text: '${v.name}')).toList()),
          Positioned(
              right: 0,
              top: 3.w,
              child: Builder(builder: (context) {
                return Container(
                  width: 43.w,
                  height: 44.w,
                  padding: EdgeInsets.only(right: 16.w, left: 5.w),
                  color: COLOR.hexColor('#f8f8f8'),
                  child: Image.asset(
                    'assets/search/ic_draw.png',
                    width: 22.w,
                    height: 22.w,
                  ),
                ).onOpaqueTap(() {
                  Scaffold.of(context).openEndDrawer();
                });
              }))
        ],
      ),
    );
  }

  Widget initTemplate(bool isVip, String name) {
    final vip = Get.find<UserService>().user.vipType;
    if (isVip && vip == 0) return NewsType1(name: name);
    return NewsType2(name: name);
  }

  Widget _buildSearch() {
    return const SearchEntryCell();
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: tabController,
      children: _tabs.map((v) {
        return initTemplate(v.isVip!, v.name!);
      }).toList(),
    );
  }

  Widget _buildDraw() {
    return Drawer(
      width: 275.w,
      shape: const Border(),
      backgroundColor: Colors.white,
      child: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(
            horizontal: 16.w, vertical: kIsWeb ? 15.w : 70.w),
        child: SingleChildScrollView(
          child: Wrap(
            spacing: 12.w,
            runSpacing: 24.w,
            children: _tabs.asMap().entries.map((v) {
              return Builder(builder: (context) {
                return Container(
                  alignment: Alignment.center,
                  width: 114.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.w),
                      border: Border.all(
                          color: COLOR.hexColor(tabController.index == v.key
                              ? '#f7585f'
                              : '#979797'))),
                  child: Text(
                    '${v.value.name}',
                    style: TextStyle(
                        color: COLOR.hexColor(tabController.index == v.key
                            ? '#f7585f'
                            : '#979797'),
                        fontSize: 14.w),
                  ),
                ).onOpaqueTap(() {
                  tabController.index = v.key;
                  Scaffold.of(context).closeEndDrawer();
                });
              });
            }).toList(),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: _buildDraw(),
      body: SafeArea(
        child: Container(
          color: Styles.color.bgColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 14.w),
              _buildSearch().baseMarginHorizontal,
              _tabs.isNotEmpty
                  ? buildTabbar(context).baseMarginLt
                  : const SizedBox.shrink(),
              Expanded(
                  child: _tabs.isNotEmpty
                      ? _buildTabBarView()
                      : const SizedBox.shrink())
            ],
          ),
        ),
      ),
    );
  }
}
