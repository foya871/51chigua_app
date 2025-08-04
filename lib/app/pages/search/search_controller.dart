/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-19 21:20:47
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-28 16:57:18
 * @FilePath: /chigua_app/lib/src/modules/search/search_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/services/storage_service.dart';
import 'package:get/get.dart';

class SearchPageController extends GetxController {
  final service = Get.find<StorageService>();
  var history = [].obs;
  var keyWord = ''.obs;

  void addHistory(String v) {
    keyWord.value = v;
    if (!history.contains(v)) {
      history.insert(0, v);
      service.setHistory(v);
    }
  }

  @override
  void onInit() {
    history.value = service.history;
    super.onInit();
  }

  void clearHistory() {
    history.value = [];
    service.deleteHistory();
  }

  void clearHistoryOne(String v) {
    history.remove(v);
    history.value = [...history];
  }
}
