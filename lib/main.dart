/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2024-11-11 21:37:55
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /51chigua_app/lib/main.dart
 */

import 'package:chigua_app/app/app.dart';
import 'package:chigua_app/app/app_prepare.dart';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';

void main() async {
  MediaKit.ensureInitialized();
  await AppPrepare.init();
  runApp(const MainApp());
}
