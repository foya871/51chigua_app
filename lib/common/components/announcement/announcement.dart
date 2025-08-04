import 'dart:async';

import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/activity/activity_model.dart';
import 'package:chigua_app/app/model/announcement/announcement.dart';
import 'package:chigua_app/app/model/announcement/home_activity.dart';
import 'package:chigua_app/app/pages/main/controllers/main_controller.dart';
import 'package:chigua_app/common/components/ad/ad_info_model.dart';
import 'package:chigua_app/common/components/announcement/version_update_box.dart';
import 'package:chigua_app/common/components/easy_toast.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/context_link.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../assets/styles.dart';
import '../../http/api_service.dart';
import '../../utils/color.dart';
import '../ad/ad_enum.dart';
import '../ad/ad_utils.dart';
import '../easy_button.dart';

ValueNotifier<double> progress = ValueNotifier(0);
final homeContoller = Get.find<MainController>();

void showTip() {
  homeContoller.changeTipState(true);
  Timer(const Duration(seconds: 5), () {
    homeContoller.changeTipState(false);
  });
}

void showAllEntranceAds() async {
  ValueNotifier<int> acitveIdx = ValueNotifier(0);
  List<Widget> _toastList = [];

  void _dismissOrNextAction() {
    if (acitveIdx.value == _toastList.length - 1) {
      SmartDialog.dismiss();
      showTip();
    } else {
      acitveIdx.value += 1;
    }
  }

  final response = await Api.getAppUrl();
  // ignore: no_leading_underscores_for_local_identifiers
  Widget _annDialog(ann) {
    return Stack(
      children: [
        Container(
          width: 300.w,
          height: 350.w,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(AppImagePath.ann_bg), fit: BoxFit.fill)),
          child: Flex(
            direction: Axis.vertical,
            children: [
              Text(
                '系统公告',
                style: TextStyle(
                    color: COLOR.hexColor('#333'),
                    fontSize: 20.w,
                    fontWeight: FontWeight.w600),
              ).padding(EdgeInsets.only(top: 125.w, bottom: 10.w)),
              Expanded(
                  child: SingleChildScrollView(
                child: Text.rich(
                        TextSpan(
                            children: contextLink(
                                ann.content,
                                TextStyle(
                                    color: COLOR.hexColor('#eb29c6'),
                                    fontSize: 14.w))),
                        style: TextStyle(
                            color: COLOR.hexColor('#333'), fontSize: 12.w))
                    .padding(EdgeInsets.symmetric(horizontal: 16.w)),
              )),
              Container(
                width: 222.w,
                height: 38.w,
                margin: EdgeInsets.symmetric(vertical: 10.w),
                child: Image.asset(AppImagePath.ann_sure),
              ).onOpaqueTap(() {
                if (response != null && response.annJumpUrl!.isNotEmpty) {
                  jumpExternalURL(response.annJumpUrl ?? "");
                } else {
                  EasyToast.show('暂无应用');
                }
              })
            ],
          ),
        )
      ],
    );
  }

  ///活动弹窗广告 78个的那个
  Widget _buildActivityAd(List<AdInfoModel> adGroup) {
    return Container(
      width: 355.w, // 适配屏幕宽度
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ...adGroup.map((ad) {
            return Padding(
              padding: EdgeInsets.only(bottom: 10.w), // 广告间距
              child: ImageView(
                ad.adImage,
                width: 355.w,
                fit: BoxFit.fitWidth,
              ).onTap(() {
                kAdjump(ad);
                if (ad.adJump.contains('activity')) {
                  SmartDialog.dismiss();
                }
              }),
            );
          }).toList(),
          SizedBox(height: 10.w), // 替换 ve
          Icon(
            Icons.cancel,
            size: 40.w,
            color: Colors.white,
          ).onTap(() {
            _dismissOrNextAction();
          }),
        ],
      ),
    );
  } // final popAds =

  ///开屏广告
  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildOpenAds(List<AdInfoModel> models) {
    final itemGap = 15.w;
    final containerW = 336.w;
    final itemW = (containerW - itemGap * 4) / 5.0;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          constraints: BoxConstraints(maxHeight: 510.w),
          width: containerW,
          child: SingleChildScrollView(
            child: Wrap(
              spacing: itemGap,
              runSpacing: 5.w,
              children: models
                  .map((v) => SizedBox(
                        width: itemW,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ImageView(
                              v.adImage ?? '',
                              width: itemW,
                              height: itemW,
                              borderRadius: BorderRadius.circular(5.w),
                            ),
                            5.w.verticalSpaceFromWidth,
                            EasyButton.child(
                              Text('立即下载',
                                  style:
                                      kTextStyle(Colors.white, fontsize: 12.w)),
                              width: 60.w,
                              height: 20.w,
                              borderRadius: BorderRadius.circular(6.w),
                              backgroundColor: Color(0xfff50070),
                            )
                          ],
                        ).onTap(() => kAdjump(v)),
                      ))
                  .toList(),
            ),
          ),
        ),
        10.w.verticalSpaceFromWidth,
        Icon(
          Icons.cancel,
          color: Colors.white,
          size: 40.w,
        ).onTap(_dismissOrNextAction),
      ],
    );
  }

  //系统更新
  final updateModel = await Api.checkVersion();
  if (updateModel != null && updateModel.hasNewVersion == true) {
    _toastList.add(
      VersionUpdateBox(
        model: updateModel,
        dismiss: _dismissOrNextAction,
      ),
    );
  }

  ///开屏广告
  final openAds = AdUtils().getAdLoadInOrder(AdApiType.INDEX_POP_ICON);
  if (openAds.isNotEmpty) {
    _toastList.add(_buildOpenAds(openAds));
  }

  //公告
  final ann = await httpInstance.get<AnnouncementModel>(
      url: 'sys/ann', complete: AnnouncementModel.fromJson);
  if (ann != null) {
    _toastList.add(_annDialog(ann));
  }

  /// 弹窗广告(三个一组)
  final bulletAds = adHelper.getAdLoadInOrder(AdApiType.START_POP_UP);

  if (bulletAds.isNotEmpty) {
    final items = bulletAds.slices(3);
    final ads = items.map((item) => _buildActivityAd(item)).toList();
    _toastList.addAll(ads);
  }

  stackDialog({
    bool clickMaskDismiss = false,
    double width = double.infinity,
    double height = double.infinity,
  }) async {
    SmartDialog.show(
        maskColor: const Color.fromRGBO(0, 0, 0, 0.5),
        builder: (_) {
          return ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, child) {
                return _toastList[value];
              });
        },
        clickMaskDismiss: clickMaskDismiss,
        onMask: () {
          if ((!kIsWeb &&
                  updateModel != null &&
                  updateModel.hasNewVersion! &&
                  updateModel.isForceUpdate == true) ||
              progress.value > 0) {
            return;
          }
        });
  }

  if (_toastList.isEmpty) return;
  await stackDialog();
}
