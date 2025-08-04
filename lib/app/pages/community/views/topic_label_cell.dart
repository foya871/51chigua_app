import 'package:chigua_app/app/model/community/topic_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chigua_app/common/utils/color.dart';

class TopicLabelCell extends StatelessWidget {
  final TopicModel topic;

  const TopicLabelCell({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.color_e1e1e1,
        borderRadius: BorderRadius.circular(2),
      ),
      child: Center(
        child: Text(
          topic.name ?? '',
          style: TextStyle(
            color: COLOR.color_666666,
            fontSize: 15.w,
          ),
        ),
      ),
    );
  }
}
