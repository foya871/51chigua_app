/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-06 10:03:21
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-07 17:15:19
 * @FilePath: /51chigua_app/lib/app/pages/home/classify_list.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/model/chigua/chigua_baseModel.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/common/components/ad_banner/insert_ad.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/news/news_cell.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:chigua_app/common/utils/enum.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ClassifyList extends StatefulWidget {
  final String classify;
  final int sortType;

  const ClassifyList(
      {super.key, required this.classify, required this.sortType});

  @override
  State<StatefulWidget> createState() => _ClassifyList();
}

class _ClassifyList extends State<ClassifyList> {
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
          'classify': widget.classify,
          'sortType': widget.sortType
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
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
          onRefresh: () => Future.sync(
                () => _pagingController.refresh(),
              ),
          child: PagedListView(
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<ChiguaBaseModel>(
                noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            }, noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            }, itemBuilder: (context, value, index) {
              if (index != 0 && intervalNum != 0 && index % intervalNum == 0) {
                return Column(
                  children: [
                    InsertAd(
                      adress: AdApiType.INSERT_ICON,
                      hasTitle: false,
                      height: 158,
                    ).marginTop(8.w),
                    NewsCell(data: value, name: value.classify![0])
                        .marginTop(8.w)
                  ],
                );
              }
              return NewsCell(data: value, name: value.classify![0])
                  .marginTop(8.w);
            }),
          )),
    );
  }
}
