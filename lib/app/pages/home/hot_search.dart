/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-31 10:39:37
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-07 09:32:13
 * @FilePath: /51chigua_app/lib/app/pages/home/hot_search.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:carousel_slider/carousel_slider.dart';
import 'package:chigua_app/app/model/chigua/hot_search_model.dart';
import 'package:chigua_app/app/pages/discover/video_tag_detail.dart';
import 'package:chigua_app/app/pages/home/news_details.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HotSearch extends StatefulWidget {
  final int? classifyId;
  final String? title;
  const HotSearch({super.key, this.classifyId, this.title});

  @override
  State<StatefulWidget> createState() => _HotSearch();
}

class _HotSearch extends State<HotSearch> {
  List<HotSearchModel> datas = [];

  Future initdata() async {
    final hots = await httpInstance.get<HotSearchModel>(
        url: '/global/getAllGlobal',
        queryMap: {'classifyId': widget.classifyId, 'page': 1, 'pageSize': 50},
        complete: HotSearchModel.fromJson);

    if (hots != null) {
      if (!mounted) return;
      setState(() {
        datas = hots;
      });
    }
  }

  void jump(HotSearchModel hot) {
    switch (hot.type) {
      case 1:
        // 跳视频
        Get.toPlayVideo(videoId: hot.jumpUrl!);
        return;
      case 2:
        // 跳吃瓜
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => NewsDetails(
                    title: hot.globalWords!, gossipId: hot.jumpUrl!)));
        return;
      case 3:
        // 跳动态
        Get.toCommunityDetail(dynamicId: hot.jumpUrl!);
        return;
      case 4:
        // 跳会员
        Get.toMembershipCenter(tabIndex: 0);
        return;
      case 5:
        // 跳标签
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    DiscoverVideoTagDetail(tagsId: hot.jumpUrl!)));
        return;
    }
  }

  @override
  void initState() {
    initdata();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (datas.isEmpty) return const SizedBox.shrink();
    return Container(
      height: 36.w,
      color: COLOR.hexColor('#ffe6c9'),
      child: Row(
        children: [
          Container(
            margin: EdgeInsets.only(left: 16.w, right: 8.w),
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            alignment: Alignment.center,
            // width: 52.w,
            height: 24.w,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.w),
                border: Border.all(
                  color: COLOR.hexColor('#f76063'),
                )),
            child: Text(
              widget.title ?? '热搜',
              style:
                  TextStyle(color: COLOR.hexColor('#f76063'), fontSize: 10.w),
            ),
          ),
          CarouselSlider.builder(
            itemCount: datas.length,
            itemBuilder: (context, index, pageViewIndex) {
              return Container(
                alignment: Alignment.centerLeft,
                width: double.infinity,
                height: double.infinity,
                child: GestureDetector(
                  child: Text(
                    '${datas[index].type == 5 ? '#' : ''}${datas[index].globalWords}',
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: COLOR.hexColor('#e89311'),
                        fontSize: 12.w,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ).onOpaqueTap(() {
                jump(datas[index]);
              });
            },
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              viewportFraction: 1,
              scrollDirection: Axis.vertical,
              aspectRatio: (300 / 36),
            ),
          )
        ],
      ),
    );
  }
}
