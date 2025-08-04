import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/app_bar/app_bar_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RulesDescriptionPage extends StatefulWidget {
  const RulesDescriptionPage({super.key});

  @override
  State<RulesDescriptionPage> createState() => _RulesDescriptionPageState();
}

class _RulesDescriptionPageState extends State<RulesDescriptionPage> {
  List<String> rulesDescriptions = [
    '1.参与五一吃瓜0元购活动完成挑战即可完成全额退回购买0元购商品费用',
    '2.活动采取每日挑战机制,挑战共有90天平台赠送5次补签机会,补签次数用完,需单独购买补签',
    '3.完成任务,即可申请提现,实时到账',
    '4.活动真实有效',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_F8F8F8,
      appBar: const AppBarView(
        backgroundColor: COLOR.white,
        titleText: "规则",
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return Column(
      children: [
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.all(16.w),
          itemCount: rulesDescriptions.length,
          itemBuilder: (BuildContext context, int index) {
            return _itemRulesDescriptionView(rulesDescriptions[index]);
          },
        ),
        SizedBox(height: 10.w),
        Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: TextView(
            "挑战活动项目",
            textSize: 16.w,
            textColor: COLOR.color_333333,
            textAlign: TextAlign.start,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.w),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          alignment: Alignment.centerLeft,
          child: _itemRulesDescriptionView("签到,评论,观看视频,观看吃瓜,收藏,喜欢"),
        ),
      ],
    );
  }

  _itemRulesDescriptionView(String content) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.w),
      child: TextView(
        content,
        textSize: 13.w,
        textColor: COLOR.color_333333,
        textAlign: TextAlign.start,
      ),
    );
  }
}
