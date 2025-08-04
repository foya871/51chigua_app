/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-06 09:44:22
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-07 09:38:24
 * @FilePath: /51chigua_app/lib/app/pages/home/classify_detail.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/model/chigua/chigua_action.dart';
import 'package:chigua_app/app/pages/home/classify_list.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ClassifyDetail extends StatefulWidget {
  final String classify;
  final String id;
  const ClassifyDetail({super.key, required this.classify, required this.id});

  @override
  State<StatefulWidget> createState() => _ClassifyDetail();
}

class _ClassifyDetail extends State<ClassifyDetail>
    with SingleTickerProviderStateMixin {
  final _tabs = [
    {'name': '最新', 'sortType': 1},
    {'name': '最热', 'sortType': 2},
  ];
  late TabController tabController;
  var datas = ChiguaAction.fromJson({});
  ValueNotifier<bool> isFavorites = ValueNotifier(false);
  Future initdata() async {
    final hots = await httpInstance.get<ChiguaAction>(
        url: 'gossip/classify/details',
        queryMap: {
          'id': widget.id,
        },
        complete: ChiguaAction.fromJson);
    if (hots != null) {
      setState(() {
        datas = hots;
        isFavorites.value = hots.isFavorites;
      });
    }
  }

  //收藏
  void handleSc(bool favorites) async {
    await httpInstance.post(
      url: 'gossip/${favorites ? 'unFavoriteClassify' : 'favoriteClassify'}',
      body: {'id': widget.id},
    );
    isFavorites.value = !favorites;
  }

  @override
  void initState() {
    initdata();
    tabController = TabController(length: _tabs.length, vsync: this);
    super.initState();
  }

  Widget buildAction() {
    return Row(
      children: [
        Text(
          '#${datas.fakeWatchTimes}人浏览过',
          style: TextStyle(color: COLOR.hexColor('#666'), fontSize: 11.w),
        ).padding(EdgeInsets.only(left: 16.w, right: 22.w)),
        Expanded(
            child: Text(
          '#${datas.fakeFavorites}人进行收藏',
          style: TextStyle(color: COLOR.hexColor('#666'), fontSize: 11.w),
        )),
        ValueListenableBuilder(
            valueListenable: isFavorites,
            builder: (context, value, child) {
              return Row(
                children: [
                  Image.asset(
                    value ? AppImagePath.home_sc_y : AppImagePath.home_sc_black,
                    width: 14.w,
                    height: 14.w,
                  ),
                  Padding(padding: EdgeInsets.only(left: 5.w)),
                  Text(
                    '${value ? '已' : ''}收藏',
                    style: TextStyle(
                        fontSize: 11.w,
                        color: COLOR.hexColor(value ? '#ff0331' : '#666')),
                  )
                ],
              ).paddingRight(16.w).onOpaqueTap(() {
                handleSc(value);
              });
            })
      ],
    );
  }

  Widget buildTabbar() {
    return TabBar(
        labelPadding: EdgeInsets.only(left: 0, right: 40.w),
        tabAlignment: TabAlignment.start,
        isScrollable: true,
        labelColor: COLOR.hexColor('#ff0331'),
        unselectedLabelColor: COLOR.hexColor('#333333'),
        indicatorColor: Colors.transparent,
        labelStyle: TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
        unselectedLabelStyle:
            TextStyle(fontSize: 14.w, fontWeight: FontWeight.w500),
        dividerColor: Colors.transparent,
        controller: tabController,
        indicatorPadding: EdgeInsets.only(bottom: 6.w),
        tabs: _tabs.map((v) => Tab(text: '${v['name']}')).toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.classify),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            Container(
              height: 32.w,
              color: COLOR.hexColor('#fdeeef'),
              child: buildAction(),
            ).sliver,
            SliverAppBar(
              pinned: true,
              title: buildTabbar(),
              elevation: 0,
              leadingWidth: 0,
              shadowColor: Colors.transparent,
              surfaceTintColor: COLOR.hexColor('#ffffff'),
              leading: const SizedBox.shrink(),
            ),
          ];
        },
        body: TabBarView(
          controller: tabController,
          children: _tabs.map((v) {
            return ClassifyList(
              classify: widget.classify,
              sortType: v['sortType'] as int,
            );
          }).toList(),
        ),
      ),
    );
  }
}
