/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-06 11:37:45
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-14 19:18:58
 * @FilePath: /51chigua_app/lib/common/components/image_viewer/image_viewer_sheet.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:chigua_app/app/services/storage_service.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

void imageViewerSheet(String src, [List<String>? images]) {
  String domain = Get.find<StorageService>().imgDomain ?? '';
  if (images != null) {
    var total = images.length;
    var initialPage = images.indexOf(src);
    ValueNotifier<int> activeIdx = ValueNotifier(initialPage + 1);
    SmartDialog.show(builder: (context) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color.fromRGBO(0, 0, 0, 0.5),
          title: ValueListenableBuilder(
              valueListenable: activeIdx,
              builder: (context, value, child) {
                return Text(
                  '${activeIdx.value}/$total',
                  style: const TextStyle(color: Colors.white),
                );
              }),
        ),
        body: PhotoViewGallery.builder(
          itemCount: images.length,
          pageController: PageController(initialPage: initialPage),
          onPageChanged: (index) => {activeIdx.value = index + 1},
          backgroundDecoration:
              const BoxDecoration(color: Color.fromRGBO(0, 0, 0, 0.5)),
          scrollPhysics: const BouncingScrollPhysics(),
          builder: (BuildContext context, int index) {
            return PhotoViewGalleryPageOptions(
              imageProvider: ImageViewProvider(domain + images[index]),
              initialScale: PhotoViewComputedScale.contained * 0.8,
              heroAttributes: PhotoViewHeroAttributes(tag: images[index]),
            );
          },
        ),
      ).onOpaqueTap(() {
        SmartDialog.dismiss();
      });
    });
    return;
  }
  SmartDialog.show(
    builder: (context) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: PhotoView(
          basePosition: Alignment.center,
          backgroundDecoration:
              const BoxDecoration(color: Color.fromRGBO(0, 0, 0, 0.5)),
          imageProvider: ImageViewProvider(domain + src),
        ),
      ).onOpaqueTap(() {
        SmartDialog.dismiss();
      });
    },
  );
}
