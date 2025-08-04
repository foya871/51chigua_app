/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-16 19:18:58
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-29 00:09:06
 * @FilePath: /51chigua_app/lib/common/components/ad_banner/ad_banner.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:carousel_slider/carousel_slider.dart';
import 'package:chigua_app/common/components/ad/ad_utils.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../ad/ad_enum.dart';

class AdBanner extends StatelessWidget {
  final AdApiType adress;
  final double? height;
  final double? width;

  const AdBanner(
      {super.key, required this.adress, this.height = 200, this.width = 400});

  // const AdBanner.index({super.key, this.height = 158, this.width = 400})
  //     : adress = AdApiType.INSERT_ICON;

  @override
  Widget build(BuildContext context) {
    final ads = AdUtils().getAdLoadInOrder(adress);
    ValueNotifier<int> idx = ValueNotifier(0);
    return ads.isNotEmpty
        ? Stack(
            alignment: AlignmentDirectional.center,
            children: [
              CarouselSlider.builder(
                itemCount: ads.length,
                itemBuilder: (context, index, pageViewIndex) {
                  return SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: GestureDetector(
                      onTap: () {
                        kAdjump(ads[index]);
                      },
                      child: ImageView(
                        ads[index].adImage ?? '',
                        fit: BoxFit.fill,
                        clipWidth: 1,
                      ),
                    ),
                  );
                },
                options: CarouselOptions(
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 1,
                  aspectRatio: ((width ?? 400) / (height ?? 158)),
                  onPageChanged: (index, reason) {
                    idx.value = index;
                  },
                ),
              ),
              Positioned(
                bottom: 10.w,
                right: 16.w,
                child: ValueListenableBuilder<int>(
                    valueListenable: idx,
                    builder: (context, value, child) {
                      return Container(
                          alignment: Alignment.center,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                  ads.length,
                                  (index) => Container(
                                        margin: EdgeInsets.only(right: 4.w),
                                        decoration: BoxDecoration(
                                          color: idx.value == index
                                              ? Colors.black
                                              : Colors.white,
                                        ),
                                        width: 10.w,
                                        height: 2.w,
                                      ))));
                    }),
              )
            ],
          )
        : const SizedBox.shrink();
  }
}
