import 'package:chigua_app/app/model/discover_gossip_classify_model/discover_gossip_classify_model.dart';
import 'package:chigua_app/app/pages/home/classify_detail.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/common/components/ad_banner/ad_banner.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/ad.dart';
import '../widgets/left_scroll_cell.dart';
import '../widgets/topic_gossip_acg_cell.dart';

class DiscoverGossipView extends StatefulWidget {
  const DiscoverGossipView({super.key});

  @override
  State<DiscoverGossipView> createState() => _DiscoverGossipViewState();
}

class _DiscoverGossipViewState extends State<DiscoverGossipView> {
  List<DiscoverGossipClassifyModel> leftNavDataList = [];
  List<DiscoverGossipClassifyModel> rightChildDataList = [];

  List<DiscoverGossipClassifyModel> favoriteDataList = [];

  String selectedFlag = '';

  late BuildContext _context;

  @override
  void initState() {
    _initLeftNavDataList();
    _initFavoriteDataList();
    super.initState();
  }

  void _initFavoriteDataList({int page = 1}) async {
    List<DiscoverGossipClassifyModel> resp = await httpInstance.get(
        url: "gossip/userFavoriteClassify",
        queryMap: {
          "page": page,
          "pageSize": 10,
        },
        complete: DiscoverGossipClassifyModel.fromJson);

    setState(() {
      favoriteDataList.addAll(resp);
    });
    if (resp.length == 10) {
      _initFavoriteDataList(page: page + 1);
    }
  }

  void _initLeftNavDataList() async {
    List<DiscoverGossipClassifyModel> resp = await httpInstance.get(
        url: "gossip/classify/list",
        queryMap: {
          "parent": true,
        },
        complete: DiscoverGossipClassifyModel.fromJson);

    setState(() {
      leftNavDataList = resp;
      if (resp.isNotEmpty && selectedFlag.isEmpty) {
        _changeSelectedFlag(resp.first.id ?? '');
      }
    });
  }

  void _initChildDataList() async {
    if (selectedFlag.isEmpty) {
      return;
    }
    List<DiscoverGossipClassifyModel> resp = await httpInstance.get(
        url: "gossip/classify/list",
        queryMap: {
          "parentId": selectedFlag,
          "parent": false,
        },
        complete: DiscoverGossipClassifyModel.fromJson);
    setState(() {
      rightChildDataList = resp;
    });
  }

  void _changeSelectedFlag(String flag) {
    if (selectedFlag == flag) {
      return;
    }
    setState(() {
      selectedFlag = flag;
      _initChildDataList();
    });
  }

  Widget _buildChildItem(DiscoverGossipClassifyModel classify) {
    // final classify = rightChildDataList[index];
    return GestureDetector(
      onTap: () {
        Navigator.push(
            _context,
            MaterialPageRoute(
                builder: (context) => ClassifyDetail(
                    classify: classify.name!, id: classify.id!)));
      },
      child: TopicGossipAcgCell(
        title: classify.name ?? '',
        leftText: "浏览次数 ${classify.fakeWatchTimes ?? ''}",
        rightText: "收藏人数 ${classify.fakeFavorites ?? ''}",
        // fakeWatchTimes: classify.fakeWatchTimes ?? 0,
        // fakeFavorites: classify.fakeFavorites ?? 0,
      ),
    );
  }

  Widget _buildMain() {
    return SingleChildScrollView(
      primary: false,
      padding: EdgeInsets.only(top: 10.w, bottom: 20.w),
      child: Wrap(
        spacing: 10.w,
        runSpacing: 12.w,
        alignment: WrapAlignment.start,
        children: [
          for (int index = 0; index < rightChildDataList.length; index++)
            _buildChildItem(rightChildDataList[index]),
        ],
      ),
    );
  }

  Widget _buildMainByFavorite() {
    return SingleChildScrollView(
      primary: false,
      padding: EdgeInsets.only(top: 10.w, bottom: 20.w),
      child: Wrap(
        spacing: 10.w,
        runSpacing: 12.w,
        alignment: WrapAlignment.start,
        children: [
          for (int index = 0; index < favoriteDataList.length; index++)
            _buildChildItem(favoriteDataList[index]),
        ],
      ),
    );
  }

  Widget _buildLeftScrollNavItem(int index) {
    final nav = leftNavDataList[index];
    bool isSelected = selectedFlag == nav.id;

    return GestureDetector(
      onTap: () => _changeSelectedFlag(nav.id ?? ''),
      child: LeftScrollCell(
        isSelected: isSelected,
        title: nav.name ?? '',
      ),
    );
  }

  Widget _buildLeftScrollNavFavoriteItem() {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFlag = 'favorite';
          if (favoriteDataList.isEmpty) {
            _initFavoriteDataList();
          }
        });
      },
      child: LeftScrollCell(
        isSelected: selectedFlag == 'favorite',
        title: '收藏',
      ),
    );
  }

  Widget _buildLeftScrollNav() {
    return SizedBox(
      width: 90.w,
      child: SingleChildScrollView(
        primary: false,
        child: Column(
          children: [
            _buildLeftScrollNavFavoriteItem(),
            for (int index = 0; index < leftNavDataList.length; index++)
              _buildLeftScrollNavItem(index),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedContent() {
    return Expanded(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // const AdBanner(adress: AdApiType.TOP_BANNER).baseMarginHorizontal,
        // 10.verticalSpace,
        // const DiscoverAd(),
        Expanded(
            child: selectedFlag == 'favorite'
                ? _buildMainByFavorite()
                : _buildMain()),
        // _buildTagsByClassify(),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    _context = context;
    return Column(
      children: [
        const AdBanner(adress: AdApiType.TOP_BANNER).baseMarginHorizontal,
        10.verticalSpace,
        Expanded(
            child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLeftScrollNav(),
            SizedBox(width: 14.w),
            _buildExpandedContent(),
            SizedBox(width: 14.w),
          ],
        ))
      ],
    );
  }
}
