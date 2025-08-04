/*
 * @Author: wangdazhuang
 * @Date: 2024-08-26 16:25:58
 * @LastEditTime: 2024-12-10 10:49:18
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/pages/main/views/main_page.dart
 */
import 'package:chigua_app/app/pages/main/views/tabs/bottom_tab5.dart';
import 'package:chigua_app/app/pages/main/views/tabs/bottom_tab_new.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lazy_load_indexed_stack/lazy_load_indexed_stack.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/common/components/navigation_bar/easy_bottom_navigation_bar.dart';
import 'package:chigua_app/app/pages/main/controllers/main_controller.dart';
import 'package:chigua_app/app/pages/main/views/tabs/bottom_tab3.dart';
import 'package:chigua_app/app/pages/main/views/tabs/bottom_tab4.dart';
import 'package:chigua_app/app/pages/main/views/tabs/bottom_tab1.dart';
import 'package:chigua_app/app/pages/main/views/tabs/bottom_tab2.dart';

import '../../ai/ai_web_view.dart';
import 'tabs/bottom_tab0.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  BottomNavigationBarItem _buildBarItem(
      {required String label,
      required String icon,
      required String activeIcon}) {
    // final isDiscover = label.startsWith('发现');
    // final size = isDiscover ? Size(60.w, 38.w) : Size(60.w, 38.w);
    final size = Size(60.w, 38.w);
    return BottomNavigationBarItem(
      label: '',
      icon: Image.asset(
        icon,
        width: size.width,
        height: size.height,
        fit: BoxFit.contain,
      ),
      activeIcon: Image.asset(
        activeIcon,
        width: size.width,
        height: size.height,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget initTabbar() {
    final homeContoller = Get.find<MainController>();
    return EasyBottomNavigationBar.common(
      currentIndex: homeContoller.currentIndex.value,
      onTap: homeContoller.changeMainTabIndex,
      items: [
        _buildBarItem(
          label: '福利',
          icon: "assets/tabbar/fuli_0.png",
          activeIcon: "assets/tabbar/fuli_1.png",
        ),
        _buildBarItem(
          label: '视频',
          icon: "assets/tabbar/video_0.png",
          activeIcon: "assets/tabbar/video_1.png",
        ),
        _buildBarItem(
          label: '吃瓜',
          icon: "assets/tabbar/cg_0.png",
          activeIcon: "assets/tabbar/cg_1.png",
        ),
        _buildBarItem(
          label: '发现',
          icon: "assets/tabbar/discover_0.png",
          activeIcon: "assets/tabbar/discover_1.png",
        ),
        _buildBarItem(
          label: 'AI',
          icon: "assets/tabbar/ai_00.png",
          activeIcon: "assets/tabbar/ai_11.png",
        ),
        _buildBarItem(
          label: '我的',
          icon: "assets/tabbar/mine_0.png",
          activeIcon: "assets/tabbar/mine_1.png",
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeContoller = Get.find<MainController>();
    return SafeArea(
      top: false,
      bottom: kIsWeb ? true : false,
      child: Scaffold(
        body: Obx(() => LazyLoadIndexedStack(
              index: homeContoller.currentIndex.value,
              preloadIndexes: const [0],
              children: const [
                BottomTab0(),
                BottomTab2(),
                BottomTabNew(),
                BottomTab3(),
                AiWebView(),
                BottomTab5()
              ],
            )),
        bottomNavigationBar: Obx(
          () => kIsWeb
              ? Container(
                  color: Styles.color.lightBgColor,
                  padding: const EdgeInsets.only(bottom: 25),
                  child: initTabbar())
              : initTabbar(),
        ),
        floatingActionButton: Obx(() {
          return homeContoller.showTip.value
              ? SizedBox(
                  height: 122.w,
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/discover/ic_fxgd.png',
                        width: 182.w,
                        height: 72.w,
                      ),
                      SizedBox(
                        height: 50.w,
                      )
                    ],
                  ),
                ).onOpaqueTap(() {
                  homeContoller.changeTipState(false);
                  homeContoller.changeMainTabIndex(2);
                })
              : const SizedBox.shrink();
        }),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ),
    );
  }
}
