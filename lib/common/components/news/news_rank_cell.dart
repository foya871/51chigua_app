/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-06 14:44:44
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-14 21:52:51
 * @FilePath: /51chigua_app/lib/common/components/news/news_rank_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/model/chigua/chigua_baseModel.dart';
import 'package:chigua_app/app/pages/home/news_details.dart';

import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewsRankCell extends StatelessWidget {
  final ChiguaBaseModel data;
  final int idx;
  const NewsRankCell({super.key, required this.idx, required this.data});

  @override
  Widget build(BuildContext context) {
    String bgSrc() {
      switch (idx) {
        case 0:
          return AppImagePath.home_rank_bg1;
        case 1:
          return AppImagePath.home_rank_bg2;
        case 2:
          return AppImagePath.home_rank_bg3;
        default:
          return AppImagePath.home_rank_bg4;
      }
    }

    String rankSrc() {
      switch (idx) {
        case 0:
          return AppImagePath.home_rank1;
        case 1:
          return AppImagePath.home_rank2;
        case 2:
          return AppImagePath.home_rank3;
        default:
          return AppImagePath.home_rank4;
      }
    }

    String classifyStr(List<String> classify) {
      if (classify.isEmpty) return '';
      var str = '';
      for (var v in classify) {
        str = '$str$v·';
      }
      return str;
    }

    return Stack(
      children: [
        Container(
          width: 368.w,
          height: 110.w,
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.w),
          decoration:
              BoxDecoration(image: DecorationImage(image: AssetImage(bgSrc()))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${Utils.numFmt(data.fakeWatchTimes!)}浏览',
                style: TextStyle(
                    color: COLOR.hexColor('#f75159'),
                    fontSize: 12.w,
                    fontWeight: FontWeight.w600),
              ).paddingLeft(33.w),
              Text(
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                data.title ?? "",
                style: TextStyle(
                    color: COLOR.hexColor('#333333'),
                    fontSize: 15.w,
                    fontWeight: FontWeight.w600),
              ).padding(EdgeInsets.only(top: 6.w, bottom: 12.w)),
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${data.nickName}·${Utils.dateFmt(data.checkAt!, [
                        'yyyy',
                        '年',
                        'mm',
                        '月',
                        'dd',
                        '日'
                      ])}·${classifyStr(data.classify!)}${Utils.numFmt(data.commentNum!)}评论',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: COLOR.hexColor('#343636'), fontSize: 11.w),
                ),
              )
            ],
          ),
        ),
        Positioned(
            child: Container(
          alignment: Alignment.center,
          width: 27.w,
          height: 27.w,
          decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(rankSrc()))),
          child: Text(
            '${idx + 1}',
            style: TextStyle(
                color: Colors.white,
                fontSize: 14.w,
                fontWeight: FontWeight.w600),
          ),
        ))
      ],
    ).onOpaqueTap(() {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => NewsDetails(
                  title: data.classify![0], gossipId: data.gossipId!)));
    });
  }
}
