/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-24 09:02:43
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-18 14:35:10
 * @FilePath: /chigua_app/lib/src/components/marqueer/marqueer_list.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/model/global_hotspot/global_hotspot_models.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marqueer/marqueer.dart';

import '../../assets/styles.dart';
import '../../../app/model/deduct/deduct_models.dart';

class MarqueerList extends StatelessWidget {
  final List<Widget> widgets;
  final Widget? sepreate;
  final MarqueerDirection? direction;
  final double? speed;
  // models时用到
  final TextStyle? textStyle;

  const MarqueerList(this.widgets,
      {super.key, this.sepreate, this.direction, this.speed})
      : textStyle = null;

  MarqueerList.single(Widget widget,
      {super.key, this.sepreate, this.direction, this.speed})
      : widgets = [widget],
        textStyle = null;

  MarqueerList.deducts(
    DeductTypeModel models, {
    super.key,
    this.sepreate,
    this.direction,
    this.speed,
    this.textStyle,
  }) : widgets = [
          Text(
            models.content,
            style: textStyle ?? TextStyle(fontSize: Styles.fontSize.xs),
          )
        ];

  MarqueerList.hotspots(
    List<GlobalHotspotModel> models, {
    super.key,
    this.direction = MarqueerDirection.ttb,
    this.speed,
    this.textStyle,
  })  : sepreate = SizedBox(height: 30.w),
        widgets = models
            .map(
              (e) => Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      AppImagePath.shi_pin_hot_flame,
                      width: 17.w,
                      height: 17.w,
                    ),
                    Flexible(
                      child: Text(
                        '#${e.globalWords}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyle ??
                            TextStyle(
                              fontSize: Styles.fontSize.s,
                              color: Styles.color.hotspotText,
                            ),
                      ),
                    )
                  ],
                ),
              ),
            )
            .toList();

  @override
  Widget build(BuildContext context) {
    return Marqueer.builder(
      pps: speed ?? 15,
      direction: direction ?? MarqueerDirection.rtl,
      restartAfterInteractionDuration: const Duration(seconds: 3),
      itemBuilder: (_, index) {
        final i = index % widgets.length;
        return widgets[i];
      },
      separatorBuilder: (_, index) {
        return sepreate ?? SizedBox(width: 64.w);
      },
    );
  }
}
