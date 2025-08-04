import 'package:get/get.dart';

import '../../../../../common/utils/enum.dart';
import '../../../../model/classify/classify_models.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_discount_controller.dart';
import 'shi_pin_tab_discount_widget.dart';
import 'shi_pin_tab_videos_general_controller.dart';
import 'shi_pin_tab_videos_general_widget.dart';
import 'shi_pin_tab_videos_latest_controller.dart';
import 'shi_pin_tab_videos_latest_widget.dart';
import 'shi_pin_tab_videos_tuijian_controller.dart';
import 'shi_pin_tab_videos_tuijian_widget.dart';
import 'shi_pin_tab_stations_widget.dart';
import 'shi_pin_tab_stations_controller.dart';

abstract class ShiPinTabFactory {
  static ShiPinTabBaseWidget create(
    int classifyId,
    ShiPinClassifyType classifyType,
  ) {
    final tag = _tagBuilder(classifyId);
    return switch (classifyType) {
      ShiPinClassifyTypeEnum.general =>
        ShiPinTabVideosGeneralWidget(controllerTag: tag),
      ShiPinClassifyTypeEnum.xiHuan =>
        ShiPinTabVideosGeneralWidget(controllerTag: tag),
      ShiPinClassifyTypeEnum.tuiJian =>
        ShiPinTabVideosTuijianWidget(controllerTag: tag),
      ShiPinClassifyTypeEnum.discount =>
        ShiPinTabDiscountWidget(controllerTag: tag),
      ShiPinClassifyTypeEnum.latest =>
        ShiPinTabVideosLatestWidget(controllerTag: tag),
      ShiPinClassifyTypeEnum.stations =>
        ShiPinTabStationsWidget(controllerTag: tag),
      _ => ShiPinTabVideosTuijianWidget(controllerTag: tag),
    };
  }

  static String _tagBuilder(int classifyId) => '$classifyId';

  static void bind(ClassifyModel classify) {
    final tag = _tagBuilder(classify.classifyId);
    switch (classify.type) {
      case ShiPinClassifyTypeEnum.general:
      case ShiPinClassifyTypeEnum.xiHuan:
        Get.lazyPut(
          () => ShiPinTabVideosGeneralController(classify),
          tag: tag,
        );
        break;
      case ShiPinClassifyTypeEnum.tuiJian:
        Get.lazyPut(
          () => ShiPinTabVideosTuijianController(classify),
          tag: tag,
        );
        break;
      case ShiPinClassifyTypeEnum.discount:
        Get.lazyPut(
          () => ShiPinTabDiscountController(classify),
          tag: tag,
        );
        break;
      case ShiPinClassifyTypeEnum.latest:
        Get.lazyPut(
          () => ShiPinTabVideosLatestController(classify),
          tag: tag,
        );
        break;
      case ShiPinClassifyTypeEnum.stations:
        Get.lazyPut(
          () => ShiPinTabStationsController(classify),
          tag: tag,
        );
        break;

      default:
      // assert(false, 'unknown classifyType ${classify.type}');
    }
  }
}
