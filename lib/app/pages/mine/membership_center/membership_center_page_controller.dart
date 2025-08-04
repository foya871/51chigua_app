import 'package:chigua_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MembershipCenterPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var tabIndex = 0.obs;
  final String getParameters = Get.parameters['tabIndex'] ?? "0";
  late final TabController tabController;

  final List<Tab> tabs = [
    const Tab(text: '会员'),
    const Tab(text: '钱包'),
    Tab(
      child: Image.asset(
        AppImagePath.mine_member_tab_zero_cost_purchase,
        height: 17.w,
        fit: BoxFit.contain,
      ),
    ),
    const Tab(text: '卡券'),
  ];

  @override
  void onInit() {
    super.onInit();
    tabIndex.value = int.parse(getParameters);
    tabController = TabController(
        length: tabs.length, vsync: this, initialIndex: tabIndex.value);
    initDatas();
  }

  void initDatas() async {
    // 可以在这里加载数据
    initViewData();
  }

  void initViewData() async {
    // 初始化视图数据，可以在这里进行一些数据的加载
  }

  @override
  void onClose() {
    tabController.dispose(); // 关闭控制器
    super.onClose();
  }
}
