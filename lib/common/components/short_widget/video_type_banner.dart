import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../utils/enum.dart';

class VideoTypeBanner extends StatelessWidget {
  final VideoTypeEnum videoType;
  final double? price;
  final bool? showFree;
  const VideoTypeBanner(
      {super.key, required this.videoType, required this.price, this.showFree});
  @override
  Widget build(BuildContext context) {
    String assets;
    if (videoType == VideoTypeValueEnum.Pay) {
      assets = AppImagePath.video_type_pay_banner;
    } else if (videoType == VideoTypeValueEnum.VIP) {
      assets = AppImagePath.video_type_vip_banner;
    } else if (showFree == true && videoType == VideoTypeValueEnum.Commmon) {
      assets = AppImagePath.video_type_free_banner;
    } else {
      return const SizedBox.shrink();
    }

    return Image.asset(assets, width: 40.w, height: 20.w);
  }
}
