/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-24 20:19:03
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-29 00:11:56
 * @FilePath: /51chigua_app/lib/app/pages/home/news_type1.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:ui';
import 'package:chigua_app/app/model/chigua/chigua_baseModel.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/common/components/ad_banner/insert_ad.dart';
import 'package:chigua_app/common/components/ad_banner/top_icon_ad.dart';
import 'package:chigua_app/common/components/news/news_cell.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/app_bg_image_button_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:chigua_app/common/components/keep_alive_wrapper.dart';

import 'package:chigua_app/common/http/api_service.dart';

import 'package:chigua_app/common/utils/enum.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../common/components/ad_banner/ad_banner.dart';

class NewsType1 extends StatefulWidget {
  final String name;
  const NewsType1({super.key, required this.name});

  @override
  State<StatefulWidget> createState() => _NewsType1();
}

class _NewsType1 extends State<NewsType1> {
  final _pageSize = 10;
  final PagingController<int, ChiguaBaseModel> _pagingController =
      PagingController(firstPageKey: 1);
  final intervalNum = AdUtils().getInsertInterval(AdApiType.INSERT_ICON);
  Future _initListData(int pageKey) async {
    final cg = await httpInstance.get<ChiguaBaseModel>(
        url: '/gossip/list',
        queryMap: {
          'pageSize': _pageSize,
          'page': pageKey,
          'classify': widget.name
        },
        complete: ChiguaBaseModel.fromJson);
    final isLastPage = cg.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(cg);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(cg, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
        child: Stack(
      children: [
        CustomScrollView(slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 7.w, left: 16.w, right: 16.w),
              child: const AdBanner(adress: AdApiType.TOP_BANNER),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.only(top: 8.w),
            sliver: PagedSliverList(
              pagingController: _pagingController,
              builderDelegate: PagedChildBuilderDelegate<ChiguaBaseModel>(
                  noMoreItemsIndicatorBuilder: (_) {
                return const NoMore();
              }, noItemsFoundIndicatorBuilder: (_) {
                return const NoData();
              }, itemBuilder: (context, value, index) {
                if (index != 0 &&
                    intervalNum != 0 &&
                    index % intervalNum == 0) {
                  return Column(
                    children: [
                      InsertAd(
                        adress: AdApiType.INSERT_IMAGE,
                        hasTitle: true,
                      ).marginTop(8.w),
                      NewsCell(data: value, name: widget.name).marginTop(8.w)
                    ],
                  );
                }
                return NewsCell(data: value, name: widget.name).marginTop(8.w);
              }),
            ),
          )
        ]),
        Positioned.fill(
            child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(color: const Color.fromRGBO(28, 28, 28, 0.9)),
        )),
        Positioned.fill(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '当前内容为吃瓜封禁秘闻\n仅对少部分会员用户开放',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.w),
            ),
            AppBgImageButtonView(
              fit: BoxFit.cover,
              width: 160.w,
              height: 36.w,
              borderRadius: BorderRadius.circular(18.w),
              imageBg: AppImagePath.mine_button_bg,
              text: '立即开通会员',
              textColor: Colors.white,
            ).marginTop(16.w).onOpaqueTap(() {
              Get.toNamed(Routes.mine_membership_center);
            })
          ],
        ))
      ],
    ));
  }
}
