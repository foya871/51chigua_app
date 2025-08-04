import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopicGossipAcgCell extends StatelessWidget {
  const TopicGossipAcgCell(
      {super.key,
      required this.title,
      required this.leftText,
      required this.rightText});

  final String title;
  final String leftText;
  final String rightText;

  static TextStyle titleTextStyle = TextStyle(
      fontSize: 15.w,
      fontWeight: FontWeight.w500,
      color: const Color(0xff333333));

  static TextStyle infoTextStyle = TextStyle(
      fontSize: 11.w,
      fontWeight: FontWeight.w400,
      color: const Color(0xff343636));

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:
          EdgeInsets.only(top: 12.w, bottom: 13.w, left: 12.w, right: 18.w),
      decoration: BoxDecoration(
        color: const Color(0xffffffff),
        // borderRadius: BorderRadius.circular(18.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15), // 阴影颜色
            offset: const Offset(0, 2), // x 和 y 方向的偏移
            blurRadius: 4.0, // 模糊半径
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(
                "assets/discover/ic_chi_gua.png",
                width: 12.w,
                height: 12.w,
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: titleTextStyle,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(leftText, style: infoTextStyle),
              Text(rightText, style: infoTextStyle),
            ],
          )
        ],
      ),
    );
  }
}
