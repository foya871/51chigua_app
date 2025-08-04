/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-30 10:57:20
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-23 09:10:25
 * @FilePath: /51chigua_app/lib/app/common/components/news_cell/news_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/model/chigua/chigua_baseModel.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/common_permission_toast.dart';
import 'package:chigua_app/common/components/image_view.dart';

import 'package:chigua_app/app/pages/home/news_details.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NewsCell extends StatelessWidget {
  final ChiguaBaseModel data;
  final String name;
  final bool? isInfo;
  const NewsCell(
      {super.key, required this.data, required this.name, this.isInfo = false});

  @override
  Widget build(BuildContext context) {
    String classifyStr(List<String> classify) {
      if (classify.isEmpty) return '';
      var str = '';
      for (var v in classify) {
        str = '$str$v·';
      }
      return str;
    }

    return Container(
      color: isInfo == true ? Colors.transparent : Colors.white,
      padding: EdgeInsets.only(bottom: 9.w),
      child: Column(
        children: [
          Stack(
            children: [
              SizedBox(
                width: 400.w,
                height: 128.w,
                child: ImageView(data.coverImg ?? ""),
              ),
              data.hotFlag == 1
                  ? Positioned(
                      right: 0,
                      top: 0,
                      child: Image.asset(
                        AppImagePath.home_ic_hot,
                        width: 52.w,
                      ))
                  : const SizedBox.shrink()
            ],
          ),
          Container(
            alignment: Alignment.centerLeft,
            margin: EdgeInsets.only(
                left: isInfo == true ? 0 : 16.w,
                right: 16.w,
                top: 9.w,
                bottom: 4.w),
            child: Text(
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              data.title ?? "",
              style: TextStyle(
                  color: COLOR.hexColor('#333333'),
                  fontSize: 15.w,
                  fontWeight: FontWeight.w600),
            ),
          ),
          Container(
            alignment: Alignment.centerLeft,
            margin: EdgeInsets.only(
                left: isInfo == true ? 0 : 16.w, right: 16.w, bottom: 4.w),
            child: Text(
              '${data.nickName}·${Utils.dateFmt(data.checkAt!, [
                    'yyyy',
                    '年',
                    'mm',
                    '月',
                    'dd',
                    '日'
                  ])}·${classifyStr(data.classify!)}${Utils.numFmt(data.fakeWatchTimes!)}浏览',
              style:
                  TextStyle(color: COLOR.hexColor('#343636'), fontSize: 11.w),
            ),
          ),
        ],
      ),
    ).onOpaqueTap(() {
      final service = Get.find<UserService>();
      if (!service.isVIP && service.freeGossipWatches == 0) {
        permissionToast(Get.context!, desc: "免费次数已用完", info: "快去开通VIP吧");
        return;
      }
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  NewsDetails(title: name, gossipId: data.gossipId!)));
    });
  }
}
