import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VideoTagCell extends StatelessWidget {
  const VideoTagCell({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.w),
      decoration: BoxDecoration(
        color: const Color(0xfffdeeef),
        borderRadius: BorderRadius.circular(18.w),
      ),
      child: Text(title),
    );
  }
}
