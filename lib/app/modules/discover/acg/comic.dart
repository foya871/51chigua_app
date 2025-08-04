import 'package:chigua_app/app/model/discover_comic_clasify_model/discover_comic_clasify_model.dart';
import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../widgets/topic_gossip_acg_cell.dart';

class ComicView extends StatefulWidget {
  const ComicView({super.key});

  @override
  State<ComicView> createState() => _ComicViewState();
}

class _ComicViewState extends State<ComicView> {
  List<DiscoverComicClasifyModel> list = [];

  @override
  void initState() {
    _initList();
    super.initState();
  }

  void _initList() async {
    List<DiscoverComicClasifyModel> resp = await httpInstance.get(
        url: "comics/other/classList",
        complete: DiscoverComicClasifyModel.fromJson);

    setState(() {
      list = resp;
    });
  }

  Widget _buildChildItem(int index) {
    final classify = list[index];
    return GestureDetector(
      onTap: () {
        Get.toComicListByClassify(
            title: classify.title ?? '', classId: classify.classId ?? 0);
      },
      child: TopicGossipAcgCell(
        title: classify.title ?? '',
        leftText: "浏览次数 ${classify.fakeWatchTimes ?? ''}",
        rightText: "喜欢人数 ${classify.fakeLikes ?? ''}",
        // fakeWatchTimes: classify.fakeWatchTimes ?? 0,
        // fakeFavorites: classify.fakeLikes ?? 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      primary: false,
      padding: EdgeInsets.only(top: 10.w, bottom: 20.w),
      child: Wrap(
        spacing: 10.w,
        runSpacing: 12.w,
        alignment: WrapAlignment.start,
        children: [
          for (int index = 0; index < list.length; index++)
            _buildChildItem(index),
        ],
      ),
    );
  }
}
