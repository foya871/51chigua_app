import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/utils/extension.dart';
import '../../app/routes/routes_parameters_jump.dart';
import '../../app/services/user_service.dart';
import '../components/popup/abstract_popup.dart';
import '../components/popup/dialog/base_confirm_dialog.dart';

class BuyFailDialog extends AbstractPopup {
  @override
  Widget build() => const SizedBox.shrink();

  @override
  Future show() {
    final userService = Get.find<UserService>();
    return BaseConfirmDialog(
      descText: '金币余额不足',
      desc2Text: '金币余额:${userService.assets.gold?.toStringAsShort()}',
      cancelText: '取消',
      confirmText: '立即充值',
      onConfirm: () => Get.toMembershipCenterGold(),
      autoBackOnCancel: true,
      autoBackOnConfirm: true,
    ).show();
  }
}
