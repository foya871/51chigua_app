// import 'package:chigua_app/app/model/discover_gossip_classify_model/discover_gossip_classify_model.dart';
// import 'package:chigua_app/app/services/user_service.dart';
// import 'package:chigua_app/common/http/api_service.dart';
import 'package:chigua_app/app/model/discover_topic_classify_model/discover_topic_classify_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:get/get.dart';

import '../../../../common/components/ad/ad_enum.dart';
import '../../../../common/components/ad_banner/ad_banner.dart';
import '../widgets/ad.dart';
import '../widgets/left_scroll_cell.dart';
import '../widgets/topic_gossip_acg_cell.dart';

// import 'package:get/get.dart';

// /gossip/classify/list

class DiscoverTopicView extends StatefulWidget {
  const DiscoverTopicView({super.key});

  @override
  State<DiscoverTopicView> createState() => _DiscoverTopicViewState();
}

class _DiscoverTopicViewState extends State<DiscoverTopicView> {
  List<DiscoverTopicClassifyModel> leftNavDataList = [];
  List<DiscoverTopicClassifyModel> rightChildDataList = [];

  List<DiscoverTopicClassifyModel> favoriteDataList = [];

  String selectedFlag = '';

  // late BuildContext _context;

  @override
  void initState() {
    _initLeftNavDataList();
    _initFavoriteDataList();
    super.initState();
  }

  void _initFavoriteDataList({int page = 1}) async {
    List<DiscoverTopicClassifyModel> resp = await httpInstance.get(
        url: "topic/subscribe/list",
        queryMap: {
          "page": page,
          "pageSize": 10,
        },
        complete: DiscoverTopicClassifyModel.fromJson);

    setState(() {
      favoriteDataList.addAll(resp);
    });
    if (resp.length == 10) {
      _initFavoriteDataList(page: page + 1);
    }
  }

  void _initLeftNavDataList() async {
    List<DiscoverTopicClassifyModel> resp = await httpInstance.get(
        url: "topic/list",
        queryMap: {
          "parent": true,
        },
        complete: DiscoverTopicClassifyModel.fromJson);

    if (resp.isEmpty) {
      return;
    }

    if (resp.isNotEmpty && selectedFlag.isEmpty) {
      setState(() {
        leftNavDataList = resp;
        selectedFlag = resp.first.id ?? '';
      });
    } else {
      setState(() {
        leftNavDataList = resp;
      });
    }
    _initChildDataList(resp.first.id ?? '');
  }

  void _initChildDataList(String parentId) async {
    List<DiscoverTopicClassifyModel> resp = await httpInstance.get(
        url: "topic/list",
        queryMap: {
          "parentId": selectedFlag,
          "parent": false,
        },
        complete: DiscoverTopicClassifyModel.fromJson);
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
    });
    _initChildDataList(flag);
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

  Widget _buildChildItem(DiscoverTopicClassifyModel classify) {
    // final classify = rightChildDataList[index];
    return GestureDetector(
      onTap: () {
        Get.toTopicDetail(
            name: classify.name ?? '', topicId: classify.id ?? '');
      },
      child: TopicGossipAcgCell(
        title: classify.name ?? '',
        leftText: "浏览次数 ${classify.fakeWatchTimes ?? ''}",
        rightText: "收藏人数 ${classify.fakeLikeNum ?? ''}",
        // fakeWatchTimes: classify.fakeWatchTimes ?? 0,
        // fakeFavorites: classify.fakeLikeNum ?? 0,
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

  Widget _buildExpandedContent() {
    return Expanded(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // const DiscoverAd(),
        Expanded(
            child: selectedFlag == 'favorite'
                ? _buildMainByFavorite()
                : _buildMain()),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    // _context = context;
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
