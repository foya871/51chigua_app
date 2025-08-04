import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/extension.dart';

class MeiRiFuLiRulePage extends StatelessWidget {
  const MeiRiFuLiRulePage({super.key});

  AppBar _buildAppBar() => AppBar(title: const Text('红包规则'));

  Widget _buildBody() {
    final ruleStyle = TextStyle(fontSize: 16.w, fontWeight: FontWeight.bold);
    return CustomScrollView(
      slivers: [
        Text('1.每日普通用户都可免费获得一个红包并通过点击获得红包奖品', style: ruleStyle).sliver,
        SizedBox(height: 10.w).sliver,
        Text('2.每日会员用户都可免费获得两个红包并通过点击获得红包奖品', style: ruleStyle).sliver,
        SizedBox(height: 34.w).sliver,
        Center(
          child: Text(
            '红包奖品',
            style: TextStyle(fontSize: 18.w, fontWeight: FontWeight.bold),
          ),
        ).sliver,
        SizedBox(height: 19.w).sliver,
        Text(
          '1个金币/3个金币/5个金币/1张观影券/3张观影券/1次免费观影次数/2次免费观影次数/1天会员/3天会员',
          style: TextStyle(fontSize: 14.w, fontWeight: FontWeight.bold),
        ).sliver,
      ],
    ).baseMarginLtr;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f8f8),
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }
}
