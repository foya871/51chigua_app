import 'package:chigua_app/common/components/image_view.dart';
// import 'package:chigua_app/common/components/no_more/no_data.dart';
// import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../../common/utils/color.dart';
import 'controller.dart';

class ComicMenuDialog extends StatefulWidget {
  const ComicMenuDialog({super.key});

  @override
  State<ComicMenuDialog> createState() => _ComicMenuDialogState();
}

class _ComicMenuDialogState extends State<ComicMenuDialog> {
  ComicPlayController controller = Get.find<ComicPlayController>();

  bool order = true;

  Widget _buildHeader() {
    return GetBuilder<ComicPlayController>(builder: (controller) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 16.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            IconButton(
                onPressed: () {
                  SmartDialog.dismiss(tag: controller.dialogTag);
                },
                icon: const Icon(
                  Icons.close,
                  color: Color(0xff999999),
                  size: 34,
                )),
            Text(
              "已更新至${controller.comicDetail.chapterNewNum}话",
              style: TextStyle(
                  fontSize: 16.w,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xff333333)),
            ),
            Padding(
              padding: EdgeInsets.only(right: 14.w),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    order = !order;
                  });
                },
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 1.w),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xffff0331)),
                    borderRadius: BorderRadius.circular(15.w),
                  ),
                  child: Text(
                    order ? '正序' : '倒序',
                    style: const TextStyle(color: Color(0xffff0331)),
                  ),
                ),
              ),
            )
          ],
        ),
      );
    });
  }

  Widget _buildNavItem(String title, bool isActive, int chapterId) {
    return GestureDetector(
      onTap: () {
        controller.jump2ByChapterId(chapterId);
        SmartDialog.dismiss(tag: controller.dialogTag);
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 14.w),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xfffdeeef) : const Color(0xffececec),
          borderRadius: BorderRadius.circular(4.w),
        ),
        child: Center(
          child: Text(title,
              style: TextStyle(
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                  color: isActive
                      ? COLOR.themeSelectedColor
                      : const Color(0xff000000))),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15.w), topRight: Radius.circular(15.w)),
      ),
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
              child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    left: 14.w,
                    right: 14.w,
                    bottom: 30.w,
                  ),
                  child: Column(
                    children: [
                      for (var item in (order
                              ? controller.comicDetail.chapterList
                              : controller.comicDetail.chapterList?.reversed
                                  .toList()) ??
                          [])
                        Padding(
                          padding: EdgeInsets.only(bottom: 13.w),
                          child: _buildNavItem(
                              item.chapterTitle ?? '',
                              controller.chapterId == item.chapterId,
                              item.chapterId),
                        ),
                    ],
                  ))),
        ],
      ),
    );
  }
}

class ComicPlay extends StatefulWidget {
  const ComicPlay({super.key});

  @override
  State<ComicPlay> createState() => _ComicPlayState();
}

class _ComicPlayState extends State<ComicPlay> {
  @override
  void initState() {
    super.initState();

    Get.find<ComicPlayController>().initComicDetail();
  }

  @override
  Widget build(BuildContext context) {
    // ComicPlayController controller = Get.find<ComicPlayController>();

    return Scaffold(
      appBar: AppBar(
        title: GetBuilder<ComicPlayController>(builder: (controller) {
          return Text(controller.comicDetail.comicsTitle ?? '');
        }),
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          GetBuilder<ComicPlayController>(builder: (controller) {
            String path = controller.comicDetail.isLike == false
                ? "assets/comics/ic_like_0.png"
                : "assets/comics/ic_like_1.png";
            return GestureDetector(
              onTap: () {
                controller.changeLike();
              },
              child: Image.asset(path, width: 52.w, height: 28.w),
            );
          }),
          SizedBox(width: 16.w),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white,
          child: GetBuilder<ComicPlayController>(builder: (controller) {
            return Column(
              children: [
                for (var item in controller.imageList) ImageView(item),
              ],
            );
            // return PagedListView(
            //   pagingController: controller.pagingController,
            //   padding: const EdgeInsets.all(0),
            //   builderDelegate: PagedChildBuilderDelegate<String>(
            //       noMoreItemsIndicatorBuilder: (_) {
            //     return const NoMore();
            //   }, noItemsFoundIndicatorBuilder: (_) {
            //     return const NoData();
            //   }, itemBuilder: (context, value, index) {
            //     return ImageView(value);
            //   }),
            // );
          }),
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.only(top: 10.w, bottom: 40.w),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15.w), topRight: Radius.circular(15.w)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GetBuilder<ComicPlayController>(builder: (controller) {
              return GestureDetector(
                onTap: () {
                  controller.jump2Prev();
                },
                child: Container(
                  width: 107.w,
                  height: 30.w,
                  decoration: BoxDecoration(
                    color: const Color(0xffe1e1e1),
                    borderRadius: BorderRadius.circular(15.w),
                  ),
                  child: Center(
                      child: Text(
                    '上一章',
                    style: TextStyle(
                        fontSize: 15.w, color: const Color(0xff666665)),
                  )),
                ),
              );
            }),
            GetBuilder<ComicPlayController>(builder: (controller) {
              return GestureDetector(
                onTap: () {
                  SmartDialog.show(
                      builder: (context) => const ComicMenuDialog(),
                      alignment: Alignment.bottomCenter,
                      tag: controller.dialogTag);
                },
                child: Container(
                  width: 107.w,
                  height: 30.w,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(15.w),
                    border: Border.all(color: const Color(0xffe1e1e1)),
                  ),
                  child: Center(
                      child: Text(
                    '目录',
                    style: TextStyle(
                        fontSize: 15.w, color: const Color(0xff666665)),
                  )),
                ),
              );
            }),
            GetBuilder<ComicPlayController>(builder: (controller) {
              return GestureDetector(
                  onTap: () {
                    controller.jump2Next();
                  },
                  child: Container(
                    width: 107.w,
                    height: 30.w,
                    decoration: BoxDecoration(
                      color: const Color(0xffe1e1e1),
                      borderRadius: BorderRadius.circular(15.w),
                    ),
                    child: Center(
                        child: Text(
                      '下一章',
                      style: TextStyle(
                          fontSize: 15.w, color: const Color(0xff666665)),
                    )),
                  ));
            }),
          ],
        ),
      ),
    );
  }
}
