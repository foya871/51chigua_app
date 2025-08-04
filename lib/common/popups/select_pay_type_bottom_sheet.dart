import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../app/model/pay/recharge_pay_type_model.dart';
import '../../app/services/user_service.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import '../assets/styles.dart';
import '../components/easy_button.dart';
import '../components/easy_toast.dart';
import '../components/inkwell_button.dart';
import '../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../utils/ad_jump.dart';
import '../utils/consts.dart';
import '../utils/enum.dart';
import '../utils/extension.dart';

class DefaultSelectPayTypeBottomSheet extends SelectPayTypeBottomSheet {
  DefaultSelectPayTypeBottomSheet({
    required super.amount,
    required super.payTypes,
    super.onPay,
    super.autoBackOnPay,
    super.addBalanceIfNotExists = true,
    super.showToastIfBalanceNotEnough = true,
  }) : super(onKf: () => kOnLineService());
}

class SelectPayTypeBottomSheet extends AbstractBottomSheet {
  final List<RechargePayTypeModel> rawPayTypes;
  List<RechargePayTypeModel>? _payTypes;
  final double amount;
  final ValueCallback<RechargePayTypeModel>? onPay;
  final VoidCallback? onKf;
  final bool? autoBackOnPay;
  final bool addBalanceIfNotExists;
  final bool showToastIfBalanceNotEnough;

  List<RechargePayTypeModel> get payTypes {
    if (_payTypes == null) {
      _payTypes = [...rawPayTypes];
      if (addBalanceIfNotExists) {
        final i =
            rawPayTypes.indexWhere((e) => e.payMent == PaymentTypeEnum.balance);
        if (i < 0) {
          _payTypes!.add(RechargePayTypeModel.balance());
        }
      }
    }
    return _payTypes!;
  }

  SelectPayTypeBottomSheet({
    required this.amount,
    required List<RechargePayTypeModel> payTypes,
    required this.addBalanceIfNotExists,
    required this.showToastIfBalanceNotEnough,
    this.onPay,
    this.onKf,
    this.autoBackOnPay,
  }) : rawPayTypes = payTypes;

  Widget _buildAmount() {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${Consts.cny}${amount.toStringAsShort()}',
                style: TextStyle(
                  color: Styles.color.primaryText,
                  fontSize: Styles.fontSize.l36,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
        ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.centerRight,
            child:
                Image.asset(AppImagePath.icons_close, width: 14.w, height: 14.w)
                    .onTap(() => Get.back()),
          ),
        ),
      ],
    );
  }

  Widget _buildPayTypes(_CheckController _) {
    if (payTypes.isEmpty) {
      return Text(
        '暂无可用支付方式',
        style: TextStyle(color: Styles.color.toastText),
      );
    }
    final rows = payTypes.map((model) {
      String icon;
      if (model.isAlipay) {
        icon = AppImagePath.icons_ali;
      } else if (model.isWechat) {
        icon = AppImagePath.icons_wx;
      } else if (model.isUnionPay) {
        icon = AppImagePath.icons_ysf;
      } else {
        icon = AppImagePath.icons_pay_balance;
      }

      final row = Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(icon, width: 38.w, height: 38.w).paddingRight(30.w),
              model.isBalance
                  ? Obx(() {
                      final _ = Get.find<UserService>();
                      final name = '${model.name} (${_.assets.bala ?? .0}元)';
                      return Text(
                        name,
                        style: TextStyle(
                          color: Styles.color.primaryText,
                          fontSize: Styles.fontSize.m,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    })
                  : Text(
                      model.name,
                      style: TextStyle(
                        color: Styles.color.primaryText,
                        fontSize: Styles.fontSize.m,
                        fontWeight: FontWeight.bold,
                      ),
                    )
            ],
          ),
          Obx(
            () => _.isSelected(model)
                ? Image.asset(
                    AppImagePath.icons_check_y,
                    width: 20.w,
                    height: 20.w,
                  )
                : const SizedBox.shrink(),
          )
        ],
      );

      return InkwellButton(
          height: 37.w,
          child: row,
          onTap: () {
            if (model.isBalance) {
              final bala = Get.find<UserService>().assets.bala ?? 0;
              if (bala < amount) {
                if (showToastIfBalanceNotEnough) {
                  EasyToast.show('余额不足,请选择其他支付方式');
                }
                return;
              }
            }
            _.onTapSelect(model);
          });
    }).toList();
    return Column(children: rows.joinHeight(18.w));
  }

  Widget _buildTips() {
    final style = TextStyle(
      color: Styles.color.dustGrayText,
      fontSize: Styles.fontSize.sm,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '温馨提示：',
          style: TextStyle(
            color: const Color(0xffff0201),
            fontSize: Styles.fontSize.sm,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text('如大额充值一直不成功，可充值其他面额的会员', style: style),
        Row(
          children: [
            Text('联系在线客服升级', style: style),
            SizedBox(width: 6.w),
            Text(
              '在线客服',
              style: TextStyle(
                color: const Color(0xffff0201),
                fontSize: Styles.fontSize.sm,
              ),
            ).onTap(onKf)
          ],
        ),
      ].joinHeight(8.w),
    );
  }

  Widget _buildButton(_CheckController _) {
    return EasyButton(
      '立即付款',
      width: double.infinity,
      height: 40.w,
      textStyle: TextStyle(
        color: const Color(0xffeacec1),
        fontSize: Styles.fontSize.m,
        fontWeight: FontWeight.bold,
      ),
      backgroundColor: const Color(0xff313233),
      borderRadius: Styles.borderRaidus.xxl,
      onTap: () async {
        if (_.selected.value.isEmpty) {
          EasyToast.show('没有可用支付方式');
          return;
        }
        onPay?.call(_.selected.value);
        if (autoBackOnPay == true) {
          Get.back();
        }
      },
    );
  }

  Widget _buildBody(_CheckController _) {
    return Container(
      height: 432.w + ScreenUtil().bottomBarHeight,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
      decoration: BoxDecoration(
        color: Styles.color.lightBgColor,
        borderRadius: Styles.borderRaidus.mTop,
      ),
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(children: [
              _buildAmount(),
              SizedBox(height: 18.w),
              _buildPayTypes(_),
              SizedBox(height: 28.w),
              _buildTips(),
            ]),
          ).marginBottom(100.w),
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildButton(_),
                  SizedBox(height: 16.w),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build() {
    return GetBuilder<_CheckController>(
      init: _CheckController(defaultSelected: payTypes.firstOrNull),
      builder: (_) => _buildBody(_),
    );
  }
}

class _CheckController extends GetxController {
  final RechargePayTypeModel? _default;
  final selected = RechargePayTypeModel.empty().obs;

  _CheckController({required RechargePayTypeModel? defaultSelected})
      : _default = defaultSelected;

  bool isSelected(RechargePayTypeModel model) =>
      model.payMent == selected.value.payMent;

  void onTapSelect(RechargePayTypeModel model) => selected.value = model;

  @override
  void onInit() {
    if (_default != null) {
      selected.value = _default;
    }
    super.onInit();
  }
}
