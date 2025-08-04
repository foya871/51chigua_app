import 'package:chigua_app/app/model/adult_game_model/adult_game_model.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:chigua_app/common/utils/consts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

class AdultGameCell extends StatelessWidget {
  const AdultGameCell({super.key, required this.model, this.refreshGameList});

  final AdultGameModel model;

  final VoidCallback? refreshGameList;

  void _onTapByGamePrice() async {
    SmartDialog.showLoading(msg: '购买中...');
    try {
      await httpInstance.post(
        url: "adultgame/buyGame",
        body: {
          "gameId": model.gameId,
        },
      );
      SmartDialog.dismiss();

      SmartDialog.showToast('购买成功', alignment: Alignment.center);
      refreshGameList?.call();
    } catch (e) {
      SmartDialog.dismiss();
    } finally {
      SmartDialog.dismiss();
    }
  }

  void _onTapByGameCheatNum() async {
    SmartDialog.showLoading(msg: '购买中...');
    try {
      await httpInstance.post(
        url: "adultgame/buyCheatNum",
        body: {
          "gameId": model.gameId,
        },
      );
      SmartDialog.dismiss();

      SmartDialog.showToast('购买成功', alignment: Alignment.center);
      refreshGameList?.call();
    } catch (e) {
      SmartDialog.dismiss();
    } finally {
      SmartDialog.dismiss();
    }
  }

  Widget _buildCopyDownUrl() {
    return GestureDetector(
      onTap: () {
        Clipboard.setData(ClipboardData(text: model.downUrl!));
        SmartDialog.showToast('复制成功', alignment: Alignment.center);
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 3.w),
        decoration: BoxDecoration(
          color: const Color(0xff31A4EA),
          borderRadius: BorderRadius.all(Radius.circular(2.w)),
        ),
        child: Text(
          "复制链接",
          style: TextStyle(
            fontSize: 11.w,
            fontWeight: FontWeight.w300,
            color: const Color(0xffffffff),
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildPrices() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              _onTapByGamePrice();
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 3.w),
              decoration: BoxDecoration(
                color: const Color(0xfffff1de),
                borderRadius: BorderRadius.all(Radius.circular(2.w)),
              ),
              child: Text(
                "￥${model.priceGold ?? 0}金币",
                style: TextStyle(
                  fontSize: 11.w,
                  color: const Color(0xffc06901),
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
        SizedBox(
          width: 10.w,
        ),
        Expanded(
          child: GestureDetector(
            onTap: () {
              _onTapByGamePrice();
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 3.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(2.w)),
                gradient: const LinearGradient(colors: [
                  Color(0xfff2d6bf),
                  Color(0xffe6b598),
                ], begin: Alignment.centerLeft, end: Alignment.centerRight),
              ),
              child: Text(
                "VIP ${model.vipPriceGold ?? model.priceGold ?? 0}金币",
                style: TextStyle(
                  fontSize: 11.w,
                  color: const Color(0xff000000),
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildGameName() {
    return Text(
      "${model.gameName}",
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 14.w,
        fontWeight: FontWeight.w500,
        color: const Color(0xff333333),
      ),
    );
  }

  Widget _buildInfos() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 1.w),
          decoration: BoxDecoration(
            color: const Color(0xffe1e1e1),
            borderRadius: BorderRadius.circular(2.w),
          ),
          child: Text(
            Consts.adultGameHostTypes[model.hostType ?? 0],
            style: TextStyle(
              fontSize: 10.w,
              color: const Color(0xff333333),
            ),
          ),
        ),
        Text(
          "已有${model.buyNum}人玩过",
          style: TextStyle(
            fontSize: 11.w,
            color: const Color(0xff363636),
          ),
        )
      ],
    );
  }

  Widget _buildCheatNumPrice() {
    return GestureDetector(
      onTap: () {
        _onTapByGameCheatNum();
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 3.w),
        decoration: BoxDecoration(
          color: const Color(0xfffff1de),
          borderRadius: BorderRadius.all(Radius.circular(2.w)),
        ),
        child: Text(
          "${model.cheatNumPrice ?? 0}金币购买作弊码",
          style: TextStyle(
            fontSize: 11.w,
            color: const Color(0xffc06901),
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildViewCheatNum() {
    return GestureDetector(
      onTap: () {
        Clipboard.setData(ClipboardData(text: model.cheatNum!));
        SmartDialog.showToast('复制成功', alignment: Alignment.center);
        // _onTapByViewCheatNum();
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 3.w),
        decoration: BoxDecoration(
          color: const Color(0xfffff1de),
          borderRadius: BorderRadius.all(Radius.circular(2.w)),
        ),
        child: Text(
          "${model.cheatNum}",
          style: TextStyle(
            fontSize: 11.w,
            color: const Color(0xffc06901),
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _buildStatusByUser() {
    if (model.isLock == false) {
      return _buildPrices();
    }

    if (model.cheatNum != null &&
        model.cheatNum!.isNotEmpty &&
        model.isLockCheatNum == false) {
      return Row(
        children: [
          Expanded(child: _buildCopyDownUrl()),
          SizedBox(
            width: 10.w,
          ),
          Expanded(child: _buildCheatNumPrice()),
        ],
      );
    }

    if (model.cheatNum != null &&
        model.cheatNum!.isNotEmpty &&
        model.isLockCheatNum == true) {
      return Row(
        children: [
          Expanded(child: _buildCopyDownUrl()),
          SizedBox(
            width: 10.w,
          ),
          Expanded(child: _buildViewCheatNum()),
        ],
      );
    }

    return _buildCopyDownUrl();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xffffffff),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ImageView(
            model.coverPicture ?? '',
            width: 128.w,
            height: 128.w,
          ),
          SizedBox(
            width: 4.4.w,
          ),
          Expanded(
              child: SizedBox(
            height: 128.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 11.w,
                ),
                _buildGameName(),
                _buildInfos(),
                // _buildPrices(),
                _buildStatusByUser(),
                SizedBox(
                  height: 10.w,
                )
              ],
            ),
          )),
          SizedBox(
            width: 10.w,
          )
        ],
      ),
    );
  }
}
