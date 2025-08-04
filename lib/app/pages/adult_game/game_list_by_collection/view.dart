import 'package:chigua_app/app/model/adult_game_model/adult_game_model.dart';
import 'package:chigua_app/common/components/adult_game_cell/view.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'controller.dart';

const _pageSize = 40;

class _GameListByCollectionList extends StatefulWidget {
  const _GameListByCollectionList(
      {super.key, required this.orderType, required this.collectionId});

  final int orderType;
  final int collectionId;

  @override
  State<_GameListByCollectionList> createState() =>
      _GameListByCollectionListState();
}

class _GameListByCollectionListState extends State<_GameListByCollectionList> {
  final PagingController<int, AdultGameModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
  }

  Future _initListData(int pageKey) async {
    final result = await httpInstance.get<AdultGameModel>(
        url: 'adultgame/getGameList',
        queryMap: {
          'gameCollectionId': widget.collectionId,
          'orderType': widget.orderType,
          'pageSize': _pageSize,
          'page': pageKey,
        },
        complete: AdultGameModel.fromJson);

    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
          onRefresh: () => Future.sync(
                () => _pagingController.refresh(),
              ),
          child: PagedListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            separatorBuilder: (context, index) {
              return SizedBox(height: 6.w);
            },
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<AdultGameModel>(
                noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            }, noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            }, itemBuilder: (context, value, index) {
              return AdultGameCell(
                  model: value,
                  refreshGameList: () {
                    _pagingController.refresh();
                  });
            }),
          )),
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}

class _BuyedGameList extends StatefulWidget {
  const _BuyedGameList({super.key, required this.collectionId});
  final int collectionId;

  @override
  State<_BuyedGameList> createState() => _BuyedGameListState();
}

class _BuyedGameListState extends State<_BuyedGameList> {
  final PagingController<int, AdultGameModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
  }

  Future _initListData(int pageKey) async {
    final result = await httpInstance.get<AdultGameModel>(
        url: 'adultgame/getBuyGameRecord',
        queryMap: {
          'gameCollectionId': widget.collectionId,
          'pageSize': _pageSize,
          'page': pageKey,
        },
        complete: AdultGameModel.fromJson);

    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
          onRefresh: () => Future.sync(
                () => _pagingController.refresh(),
              ),
          child: PagedListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            separatorBuilder: (context, index) {
              return SizedBox(height: 6.w);
            },
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<AdultGameModel>(
                noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            }, noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            }, itemBuilder: (context, value, index) {
              return AdultGameCell(
                  model: value,
                  refreshGameList: () {
                    _pagingController.refresh();
                  });
            }),
          )),
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}

class GameListByCollection extends StatefulWidget {
  const GameListByCollection({super.key});

  @override
  State<GameListByCollection> createState() => _GameListByCollectionState();
}

class _GameListByCollectionState extends State<GameListByCollection>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    Get.find<GameListByCollectionController>().initTabController(this);
  }

  Widget buildTabbar() {
    final controller = Get.find<GameListByCollectionController>();

    return TabBar(
        labelPadding: EdgeInsets.only(left: 0, right: 40.w),
        tabAlignment: TabAlignment.start,
        isScrollable: true,
        labelColor: const Color(0xffff0331),
        unselectedLabelColor: const Color(0xff333333),
        indicatorColor: Colors.transparent,
        labelStyle: TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
        unselectedLabelStyle:
            TextStyle(fontSize: 14.w, fontWeight: FontWeight.w500),
        dividerColor: Colors.transparent,
        controller: controller.tabController,
        indicatorPadding: EdgeInsets.only(bottom: 6.w),
        tabs: controller.orderTypes
            .map((v) => Tab(text: '${v['type']}'))
            .toList());
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GameListByCollectionController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(controller.title),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              pinned: true,
              title: buildTabbar(),
              elevation: 0,
              leadingWidth: 0,
              shadowColor: Colors.transparent,
              surfaceTintColor: const Color(0xffffffff),
              leading: const SizedBox.shrink(),
            ),
          ];
        },
        body: TabBarView(
          controller: controller.tabController,
          children: controller.orderTypes.map((v) {
            if (v['order'] == 3) {
              return _BuyedGameList(collectionId: controller.collectionId);
            }
            return _GameListByCollectionList(
              orderType: v['order'] as int,
              collectionId: controller.collectionId,
            );
          }).toList(),
        ),
      ),
    );
  }
}
