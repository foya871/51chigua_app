/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2024-12-03 19:35:31
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/app.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:chigua_app/common/assets/styles.dart';
import 'package:chigua_app/app/routes/pages.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:chigua_app/app/pages/main/controllers/main_controller.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    const initialRoute = Routes.launch;
    return ScreenUtilInit(
      designSize: const Size(400, 690),
      child: GetMaterialApp(
        theme: ThemeData(
          primaryColor: Colors.black,
          scaffoldBackgroundColor: Styles.color.bgColor,
          textTheme: TextTheme(
            bodySmall: TextStyle(color: Styles.color.primaryText),
            bodyLarge: TextStyle(color: Styles.color.primaryText),
            bodyMedium: TextStyle(color: Styles.color.primaryText),
          ),
          actionIconTheme: ActionIconThemeData(
            backButtonIconBuilder: (_) => const Icon(Icons.arrow_back_ios_new),
          ),
          appBarTheme: AppBarTheme(
            centerTitle: true,
            // scrolledUnderElevation: 0.0,
            backgroundColor: Styles.color.bgColor,
            titleTextStyle: TextStyle(
              fontSize: 18, // Styles.fontSize.appBarTitle,
              color: Styles.color.primaryText,
              fontWeight: FontWeight.bold,
            ),
            elevation: 0.01,
            shadowColor: Colors.white.withOpacity(0.5),
            iconTheme: IconThemeData(color: COLOR.hexColor('#999999')),
            surfaceTintColor: COLOR.hexColor('#ffffff'),
            actionsIconTheme:
                IconThemeData(color: Styles.color.appBarIconColor),
            toolbarTextStyle: TextStyle(color: Styles.color.primaryText),
          ),
        ),
        initialRoute: initialRoute,
        getPages: Pages.pages,
        // onGenerateRoute: (settings) {
        //   return generateRoute(settings, context);
        // },
        navigatorObservers: [CustomNavigatorObserver()],
        builder: (context, child) {
          // ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
          //   return Container(
          //     decoration: const BoxDecoration(color: Colors.red),
          //   );
          // };
          return FlutterSmartDialog(child: child);
        },
      ),
    );
  }
}

class CustomNavigatorObserver extends NavigatorObserver {
  @override
  void didPop(Route route, Route? previousRoute) {
    MainController? mainvc;
    try {
      // web页面刷新会丢失MainController
      mainvc = Get.find<MainController>();
    } catch (e) {
      logger.i(
          'didPop route:${route.settings.name},prev:${previousRoute?.settings.name}, $e');
    }
    final index = mainvc?.currentIndex.value;
    final needRefreshIndex = index == MainController.mineIndex ||
        index == MainController.shiPinIndex;
    if (needRefreshIndex &&
        previousRoute != null &&
        (previousRoute.settings.name ?? '').startsWith("/home/")) {
      Get.find<UserService>().updateAll();
    }
    super.didPop(route, previousRoute);
  }
}
