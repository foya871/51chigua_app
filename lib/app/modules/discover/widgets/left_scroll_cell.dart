import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LeftScrollCell extends StatelessWidget {
  const LeftScrollCell(
      {super.key, this.isSelected = false, required this.title});

  static const Color selectedColorRed = Color(0xffff0331);
  static const Color selectedColorGrey = Color(0xfff0f0f0);
  static const Color unselectedTextColorGrey = Color(0xff666666);
  static double fontSize = 14.w;

  final bool isSelected;
  final String title;

  @override
  Widget build(BuildContext context) {
    List<Widget> stackChildren = [
      Container(
        padding: EdgeInsets.symmetric(vertical: 21.w),
        color: isSelected ? selectedColorGrey : Colors.transparent,
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              color: isSelected ? selectedColorRed : unselectedTextColorGrey,
            ),
          ),
        ),
      ),
    ];

    if (isSelected) {
      stackChildren.add(Positioned(
        left: 0,
        top: 0,
        bottom: 0,
        child: Container(
          width: 2.w,
          color: selectedColorRed,
        ),
      ));
    }
    return Stack(
      children: stackChildren,
    );
  }
}
