import 'package:chigua_app/generate/app_image_path.dart';
import 'package:flutter/services.dart';

import '../components/dialog.dart';
import 'logger.dart';

class AppUtils {
  static copyToClipboard(String content) async {
    try {
      if (content.isNotEmpty) {
        await Clipboard.setData(ClipboardData(text: content));
        showToast("复制成功");
      }
    } catch (e) {
      logger.e(e);
      showToast("复制失败");
    }
  }

  /// 获取用户是什么级别的
  /// [type]  3=周卡  4=月卡  5=金币周卡 6=永久卡 7=一卡通
  static String getUserVipType(int vipType) {
    logger.d(vipType);
    if (vipType == 3) {
      return AppImagePath.mine_card_weekly_id;
    }
    if (vipType == 4) {
      return AppImagePath.mine_card_month_id;
    }
    if (vipType == 5) {
      return AppImagePath.mine_card_gold_weekly_id;
    }
    if (vipType == 6) {
      return AppImagePath.mine_card_lifetime_id;
    }
    if (vipType == 7) {
      return AppImagePath.mine_card_universal_id;
    }
    return "";
  }
}
