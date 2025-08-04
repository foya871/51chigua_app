import 'package:chigua_app/app/model/comic_chapter_detail_model/comic_chapter_detail_model.dart';
import 'package:chigua_app/app/model/comic_detail_model/comic_detail_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

class ComicPlayController extends GetxController {
  ComicDetailModel comicDetail = ComicDetailModel();

  ComicChapterDetailModel chapterDetail = ComicChapterDetailModel();

  int comicsId = 0;

  int chapterId = 0;

  int pages = 5;

  final String dialogTag = 'comic_menu_dialog';

  List<String> get imageList => chapterDetail.imgList?.sublist(0, pages) ?? [];

  void changePages() {
    if (chapterDetail.imgList == null) return;
    pages = chapterDetail.imgList!.length;
    update();
  }

  @override
  void onInit() {
    super.onInit();
    comicsId = int.parse(Get.parameters['comicsId'] ?? '0');
    chapterId = int.parse(Get.parameters['chapterId'] ?? '0');

    if (chapterId == 0) {
      byChapterIdIsZero();
    } else {
      initComicDetail();
      initChapterDetail(chapterId);
    }
  }

  void byChapterIdIsZero() async {
    ComicDetailModel result = await httpInstance.get(
        url: "comics/base/info",
        queryMap: {
          'comicsId': comicsId,
        },
        complete: ComicDetailModel.fromJson);

    jump2ByChapterId(
        result.lastReadChapterId ?? result.chapterList?[0].chapterId ?? 0);
  }

  void jump2ByChapterId(int chapterId) {
    Get.offNamed(Routes.comicPlay, parameters: {
      'comicsId': comicsId.toString(),
      'chapterId': chapterId.toString(),
    });
  }

  Future changeLike() async {
    bool isLike = comicDetail.isLike == false ? true : false;
    await httpInstance.post(url: "comics/like/submit", body: {
      'comicsId': comicsId,
      'isLike': isLike,
    });

    final copyComicDetail = comicDetail.copyWith(isLike: isLike);

    comicDetail = copyComicDetail;
    update();
  }

  Future initComicDetail() async {
    ComicDetailModel result = await httpInstance.get(
        url: "comics/base/info",
        queryMap: {
          'comicsId': comicsId,
        },
        complete: ComicDetailModel.fromJson);

    comicDetail = result;

    update();
  }

  Future initChapterDetail(int chapterId) async {
    this.chapterId = chapterId;
    ComicChapterDetailModel result = await httpInstance.get(
        url: "comics/base/chapterInfo",
        queryMap: {
          'chapterId': chapterId,
        },
        complete: ComicChapterDetailModel.fromJson);

    pages = 5;
    chapterDetail = result;

    update();

    Future.delayed(const Duration(seconds: 3), () {
      changePages();
    });
  }

  void jump2Next() {
    if (chapterId == 0 || comicDetail.chapterList == null) return;

    if (chapterId == comicDetail.chapterList!.last.chapterId) {
      SmartDialog.showToast('已经是最后一章了');
      return;
    }

    int index = comicDetail.chapterList!
        .indexWhere((element) => element.chapterId == chapterId);
    if (index == comicDetail.chapterList!.length - 1) return;

    jump2ByChapterId(comicDetail.chapterList![index + 1].chapterId ?? 0);
  }

  void jump2Prev() {
    if (chapterId == 0 || comicDetail.chapterList == null) return;

    if (chapterId == comicDetail.chapterList!.first.chapterId) {
      SmartDialog.showToast('已经是第一章了');
      return;
    }

    int index = comicDetail.chapterList!
        .indexWhere((element) => element.chapterId == chapterId);

    if (index == 0) return;

    jump2ByChapterId(comicDetail.chapterList![index - 1].chapterId ?? 0);
  }
}
