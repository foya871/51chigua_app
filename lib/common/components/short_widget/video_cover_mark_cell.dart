import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/styles.dart';
import '../../utils/enum.dart';

class VideoCoverMarkCell extends StatelessWidget {
  final CoverImgMark? mark;

  const VideoCoverMarkCell({super.key, this.mark});

  @override
  Widget build(BuildContext context) {
    String text = '';
    Color bgColor = Styles.color.transparent;
    if (mark == CoverImgMarkEnum.zhCaption) {
      text = '中字';
      bgColor = Styles.color.purple;
    } else if (mark == CoverImgMarkEnum.wuMa) {
      text = '无码';
      bgColor = Styles.color.orange;
    }
    if (text.isEmpty) return const SizedBox.shrink();

    return Container(
      width: 38.w,
      height: 18.w,
      decoration: BoxDecoration(
        borderRadius: Styles.borderRadius.mRightBottom,
        color: bgColor,
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: Styles.color.whiteText,
            fontSize: Styles.fontSize.xs,
          ),
        ),
      ),
    );
  }
}
