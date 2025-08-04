import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../common/assets/styles.dart';
import '../../../common/components/easy_toast.dart';
import '../../../common/components/popup/dialog/future_loading_dialog.dart';
import '../../../common/popups/buy_gold_bottom_sheet.dart';
import '../../../common/utils/consts.dart';
import '../../../common/utils/extension.dart';
import '../../../common/utils/utils.dart';
import '../../api/api.dart';
import '../../model/video_base_model.dart';
import '../../services/user_service.dart';

class VideoBuyDiscountRow extends StatefulWidget {
  final VideoBaseModel video;
  final int discountRate;

  const VideoBuyDiscountRow(this.video,
      {super.key, required this.discountRate});
  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<VideoBuyDiscountRow> {
  double get _discountPrice =>
      ((widget.video.price ?? .0) * widget.discountRate / 100.0);

  String get _discountPriceText => _discountPrice.toStringAsShort();

  void _onTapBuy() async {
    if (widget.video.videoId == null) return;
    final goldEnough = Get.find<UserService>().checkGold(_discountPrice);
    if (!goldEnough) {
      BuyGoldBottomSheet(title: '余额不足,购买此视频需要$_discountPriceText金币').show();
      return;
    }
    final future = Api.buyVideo(videoId: widget.video.videoId!);
    final ok = await FutureLoadingDialog(future).show();
    if (ok == true) {
      if (!mounted) return;
      setState(() {
        widget.video.incomeCount = (widget.video.incomeCount ?? 0) + 1;
        widget.video.isBuy = true;
      });
      EasyToast.show('购买成功');
      Get.find<UserService>().updateAPIAssetsInfo();
    }
  }

  Widget _buildPrice() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '热销价${Consts.cny}',
          style: TextStyle(
            fontSize: Styles.fontSize.sm,
            color: const Color(0xffff3b5a),
          ),
        ),
        Text(
          _discountPriceText,
          style: TextStyle(
            fontSize: Styles.fontSize.xxxl,
            color: const Color(0xffff0331),
            height: 1.1,
          ),
        ),
        SizedBox(width: 6.w),
        Text(
          '原价${Consts.cny}${widget.video.priceText}',
          style: TextStyle(
            fontSize: Styles.fontSize.sm,
            color: const Color(0xa7ff3b5a),
            decoration: TextDecoration.lineThrough,
            decorationColor: const Color(0xa7ff3b5a),
          ),
        )
      ],
    );
  }

  Widget _buildIncomeCount() {
    return Text(
      '销量：${Utils.numFmt(widget.video.incomeCount ?? 0)}',
      style: TextStyle(
        fontSize: Styles.fontSize.s,
        color: const Color(0xff343636),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String btnAsset = '';
    VoidCallback? onTap;
    if (widget.video.isBuy == true) {
      btnAsset = AppImagePath.shi_pin_discount_yi_gou_mai;
    } else {
      btnAsset = AppImagePath.shi_pin_discount_buy_now;
      onTap = _onTapBuy;
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPrice(),
            _buildIncomeCount(),
          ],
        ),
        Image.asset(
          btnAsset,
          width: 109.w,
          height: 37.8.w,
        ).onTap(onTap),
      ],
    );
  }
}
