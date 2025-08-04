import 'package:chigua_app/app/model/mine/advertisement_for_rent_model.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/app_bg_image_button_view.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:chigua_app/common/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../tab_controller/tab_official_page_controller.dart';

///联系官方
class TabOfficialPage extends GetView<TabOfficialPageController> {
  const TabOfficialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: BaseRefreshWidget(
        controller,
        child: PagedListView<int, AdvertisementForRentModel>(
          pagingController: controller.pagingController,
          builderDelegate: PagedChildBuilderDelegate<AdvertisementForRentModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) {
              return itemOfficialMessageView(value);
            },
          ),
        ),
      ),
    );
  }

  Widget itemOfficialMessageView(AdvertisementForRentModel model) {
    return Container(
      margin: EdgeInsets.only(top: 16.w, left: 16.w, right: 16.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ImageView(
            "",
            width: 44.w,
            height: 44.w,
            fit: BoxFit.cover,
            borderRadius: BorderRadius.circular(22.w),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(left: 10.w),
              decoration: BoxDecoration(
                color: COLOR.color_F0F0F0,
                borderRadius: BorderRadius.circular(8.w),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Column(
                children: [
                  SizedBox(height: 20.w),
                  TextView(
                    model.title ?? "",
                    textSize: 20.w,
                    textColor: COLOR.color_333333,
                    fontWeight: FontWeight.w700,
                  ),
                  // SizedBox(height: 20.w),
                  // ListView.builder(
                  //   shrinkWrap: true,
                  //   physics: const NeverScrollableScrollPhysics(),
                  //   itemCount: 4,
                  //   padding: EdgeInsets.zero,
                  //   itemBuilder: (BuildContext context, int index) {
                  //     return Padding(
                  //       padding: EdgeInsets.only(bottom: 20.w),
                  //       child: TextView(
                  //         "${index + 1}",
                  //         textSize: 13.w,
                  //         textColor: COLOR.color_333333,
                  //         textAlign: TextAlign.start,
                  //       ),
                  //     );
                  //   },
                  // ),
                  SizedBox(height: 20.w),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 3,
                    padding: EdgeInsets.zero,
                    itemBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 20.w),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextView(
                                model.contactNo ?? "",
                                textSize: 14.w,
                                textColor: COLOR.color_666666,
                                textAlign: TextAlign.start,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                if (model.contactNo != null &&
                                    model.contactNo?.toString().trim() != "") {
                                  AppUtils.copyToClipboard(model.contactNo!);
                                }
                              },
                              child: AppBgImageButtonView(
                                width: 58.w,
                                height: 24.w,
                                imageBg: AppImagePath.mine_button_bg,
                                fit: BoxFit.cover,
                                borderRadius: BorderRadius.circular(12.w),
                                text: "复制",
                                textColor: COLOR.white,
                                textSize: 14.w,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20.w),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
