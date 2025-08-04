import 'package:chigua_app/app/model/adult_game_model/adult_game_model.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class GameListByCollectionController extends GetxController {
  int collectionId = 0;

  String title = '';

  final PagingController<int, AdultGameModel> _pagingController =
      PagingController(firstPageKey: 1);

  final orderTypes = [
    {
      "order": 1,
      "type": "最新",
    },
    {
      "order": 2,
      "type": "最热",
    },
    {
      "order": 3,
      "type": "已购",
    }
  ];

  late TabController tabController;

  final gameList = <AdultGameModel>[].obs;

  void initTabController(TickerProvider vsync) {
    tabController = TabController(length: orderTypes.length, vsync: vsync);
  }

  @override
  void onInit() {
    super.onInit();

    if (Get.parameters.isNotEmpty) {
      collectionId = int.parse(Get.parameters['collectionId'] ?? '0');
      title = Get.parameters['title'] ?? '';
    }

    _pagingController.addPageRequestListener((pageKey) {
      getGameListByCollection(pageKey);
    });
  }

  Future getGameListByCollection(int pageKey) async {
    final result = await httpInstance.get(
      url: "adultgame/getGameList",
      queryMap: {
        'gameCollectionId': collectionId,
        'page': pageKey,
        'pageSize': 10,
        'order': orderTypes[0]['order'],
      },
    );

    if (result.length < 10) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }
}
