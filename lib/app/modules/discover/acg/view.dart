/*
 * @Author: wdz
 * @Date: 2025-07-18 12:49:22
 * @LastEditTime: 2025-07-29 00:36:04
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/modules/discover/acg/view.dart
 */
import 'package:chigua_app/common/components/ad/ad_enum.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/components/ad_banner/ad_banner.dart';
import '../widgets/ad.dart';
import '../widgets/left_scroll_cell.dart';
import 'acg_nav_model.dart';
import 'comic.dart';
import 'game.dart';

ACGNavModel acgGame = ACGNavModel(id: '黄油1', name: '黄油');
ACGNavModel acgComic = ACGNavModel(id: '漫画2', name: '漫画');

class DiscoverACGView extends StatefulWidget {
  const DiscoverACGView({super.key});

  @override
  State<DiscoverACGView> createState() => _DiscoverACGViewState();
}

class _DiscoverACGViewState extends State<DiscoverACGView> {
  List<ACGNavModel> leftNavDataList = [acgGame, acgComic];

  String selectedFlag = acgGame.id;

  Widget game = const GameView();
  Widget comic = const ComicView();

  Widget get selectedWidget => selectedFlag == acgGame.id ? game : comic;

  void _changeSelectedFlag(String flag) {
    if (selectedFlag == flag) {
      return;
    }
    setState(() {
      selectedFlag = flag;
    });
  }

  Widget _buildLeftScrollNavItem(int index) {
    final nav = leftNavDataList[index];
    bool isSelected = selectedFlag == nav.id;
    return GestureDetector(
      onTap: () => _changeSelectedFlag(nav.id),
      child: LeftScrollCell(
        key: Key(nav.id),
        isSelected: isSelected,
        title: nav.name,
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
        // const DiscoverAd(),
        // Expanded(child: _buildMain()),
        Expanded(child: selectedWidget),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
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
          ),
        )
      ],
    );
  }
}
