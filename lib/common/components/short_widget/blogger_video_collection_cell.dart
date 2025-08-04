/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-18 09:56:39
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2024-11-07 16:17:20
 * @FilePath: /51chigua_app/lib/common/components/short_widget/blogger_video_collection_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chigua_app/common/components/image_view.dart';
import '../../assets/styles.dart';
import '../../../app/model/blogger/blogger_video_collection.dart';
import '../easy_button.dart';
import '../../utils/extension.dart';

enum _Type { tag, station }

class BloggerVideoCollectionCell extends StatelessWidget {
  final BloggerVideoCollectionModel model;
  final _Type _type;

  const BloggerVideoCollectionCell.tag(this.model, {super.key})
      : _type = _Type.tag;
  const BloggerVideoCollectionCell.station(this.model, {super.key})
      : _type = _Type.station;

  void jumpToDetail() {}

  @override
  Widget build(BuildContext context) {
    if (_type == _Type.tag) {
      return EasyButton(
        model.collectionName,
        backgroundColor: Styles.color.lightBgColor,
        textStyle: TextStyle(
          overflow: TextOverflow.ellipsis,
          color: Styles.color.greyBlackText,
          fontSize: Styles.fontSize.sm,
        ),
        width: 87.w,
        height: 32.w,
        borderRadius: Styles.borderRadius.xs,
        padding: EdgeInsets.symmetric(horizontal: 6.w),
        onTap: jumpToDetail,
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ImageView(
            model.coverImg,
            width: 136.w,
            height: 72.w,
            borderRadius: Styles.borderRadius.m,
          ),
          SizedBox(height: 10.w),
          Text(
            model.collectionName,
            style: TextStyle(fontSize: Styles.fontSize.s),
          )
        ],
      ).onTap(jumpToDetail);
    }
  }
}
