/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-06 21:43:19
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-02 14:17:36
 * @FilePath: /51chigua_app/lib/app/pages/shi_pin/common/base/shi_pin_entry_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../common/utils/extension.dart';
import '../../../../routes/routes.dart';

class ShiPinEntryCell extends StatelessWidget {
  const ShiPinEntryCell({super.key});

  Widget _buildOne(String assets, VoidCallback onTap) {
    return Container(
      width: 178.w,
      height: 72.w,
      alignment: Alignment.center,
      child: Image.asset(assets),
    ).onTap(onTap);
  }

  Widget _buildMianFeiKanPian() => _buildOne(
        AppImagePath.shi_pin_free,
        () => Get.toNamed(Routes.mianFeiKanPian),
      );
  Widget _buildChiGuaReBang() => _buildOne(
        AppImagePath.shi_pin_cgrb,
        () => Get.toNamed(Routes.gossipRankHistory),
      );
  Widget _buildAiKeJi() => _buildOne(
        AppImagePath.shi_pin_ai,
        () => Get.toAiHome(),
      );
  Widget _buildMeiRiFuLi() => _buildOne(
        AppImagePath.shi_pin_mrfl,
        () => Get.toNamed(Routes.meiRiFuLi),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // _buildMianFeiKanPian(),
            _buildChiGuaReBang(),
            _buildMeiRiFuLi()
          ],
        ),
        // SizedBox(height: 8.w),
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     _buildAiKeJi(),
        //     _buildMeiRiFuLi(),
        //   ],
        // )
      ],
    );
  }
}
