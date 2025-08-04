import 'package:chigua_app/app/model/comic_cell_model/comic_cell_model.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ComicCell extends StatelessWidget {
  const ComicCell({super.key, required this.model});

  final ComicCellModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xffffffff),
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 178 / 228,
                child: ImageView(
                  model.coverImg ?? '',
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(
                height: 4.w,
              ),
              Expanded(
                  child: Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Text(
                  model.comicsTitle ?? '',
                  style: TextStyle(
                      fontSize: 14.w,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff333333)),
                  textAlign: TextAlign.left,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              )),
              SizedBox(
                height: 4.w,
              ),
              Padding(
                padding: EdgeInsets.only(left: 4.w, right: 4.w, bottom: 4.w),
                child: Text(
                  model.isEnd == true
                      ? '完结 共${model.chapterNewNum}话'
                      : '连载 更新至${model.chapterNewNum}话',
                  style: TextStyle(
                      fontSize: 11.w,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff343636)),
                ),
              ),
            ]));
  }
}
