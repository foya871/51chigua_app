import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VideoTagHotIcon extends StatelessWidget {
  const VideoTagHotIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          "assets/icon/ic_hot.png",
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
        ),
        Positioned(
          top: 4.w,
          left: 0,
          right: 0,
          bottom: 0,
          child: Center(
            child: Text(
              "热",
              style: TextStyle(fontSize: 8.w, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
