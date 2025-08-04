import 'package:chigua_app/app/model/adult_game_collection_model/adult_game_collection_model.dart';
import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../widgets/topic_gossip_acg_cell.dart';

class GameView extends StatefulWidget {
  const GameView({super.key});

  @override
  State<GameView> createState() => _GameViewState();
}

class _GameViewState extends State<GameView> {
  final _pageSize = 10;
  final PagingController<int, AdultGameCollectionModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    // _initList();
    _pagingController.addPageRequestListener((pageKey) {
      _initList(pageKey);
    });
    super.initState();
  }

  void _initList(int pageKey) async {
    List<AdultGameCollectionModel> resp = await httpInstance.get(
        url: "adultgame/getGameCollection",
        queryMap: {
          "page": pageKey,
          "pageSize": _pageSize,
        },
        complete: AdultGameCollectionModel.fromJson);

    // setState(() {
    //   list = resp;
    // });

    final isLastPage = resp.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(resp);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(resp, nextPageKey as int?);
    }
  }

  Widget _buildChildItem(int index) {
    final classify = _pagingController.itemList![index];

    return Padding(
      padding: EdgeInsets.only(top: 12.w),
      child: GestureDetector(
        onTap: () {
          Get.toAdultGameListByCollection(
              collectionId: classify.gameCollectionId ?? 0,
              title: classify.gameCollectionName ?? '');
        },
        child: TopicGossipAcgCell(
          title: classify.gameCollectionName ?? '',
          leftText: "浏览次数 ${classify.fakeWatchTimes ?? ''}",
          rightText: "已购人数 ${classify.fakeBuyNum ?? ''}",
          // fakeWatchTimes: classify.fakeWatchTimes ?? 0,
          // fakeFavorites: classify.fakeBuyNum ?? 0,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
          onRefresh: () => Future.sync(
                () => _pagingController.refresh(),
              ),
          child: PagedListView(
            // primary: false,
            pagingController: _pagingController,
            builderDelegate:
                PagedChildBuilderDelegate<AdultGameCollectionModel>(
                    noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            }, noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            }, itemBuilder: (context, value, index) {
              return _buildChildItem(index);
            }),
          )),
    );

    // return SingleChildScrollView(
    //   primary: false,
    //   padding: EdgeInsets.only(top: 10.w, bottom: 20.w),
    //   child: Wrap(
    //     spacing: 10.w,
    //     runSpacing: 12.w,
    //     alignment: WrapAlignment.start,
    //     children: [
    //       for (int index = 0; index < list.length; index++)
    //         _buildChildItem(index),
    //     ],
    //   ),
    // );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}
