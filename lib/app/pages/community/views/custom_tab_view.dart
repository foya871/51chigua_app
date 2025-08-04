import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTabView extends StatelessWidget {
  final String text;
  final bool isSelected;

  const CustomTabView(
      {super.key, required this.text, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final fontSize = Styles.fontSize.sm;
    const selectedColor = COLOR.color_fe0036;
    const unselectedColor = COLOR.color_333333;
    return Container(
      width: 87.w,
      height: 35.w,
      padding: EdgeInsets.symmetric(horizontal: 0.w),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(isSelected
              ? 'assets/community/community_tab_selected.png'
              : 'assets/community/community_tab_default.png'),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.center,
      child: Tab(
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? selectedColor : unselectedColor,
            fontSize: fontSize,
          ),
        ),
      ),
    );
  }
}
