/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-28 16:12:45
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-29 00:12:30
 * @FilePath: /51chigua_app/lib/app/pages/home/news_details.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/model/chigua/chigua_details.dart';
import 'package:chigua_app/app/model/comment/comment_send_model.dart';

import 'package:chigua_app/app/pages/home/topic_details.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/ad_banner/top_icon_ad.dart';
import 'package:chigua_app/common/components/base_page/base_loading_widget.dart';
import 'package:chigua_app/common/components/circle_image.dart';
import 'package:chigua_app/common/components/easy_toast.dart';
import 'package:chigua_app/common/components/image_upload/image_comm.dart';
import 'package:chigua_app/app/pages/home/comment_list.dart';
import 'package:chigua_app/app/pages/home/hot_search.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/image_viewer/image_viewer_sheet.dart';
import 'package:chigua_app/common/components/news/news_cell.dart';
import 'package:chigua_app/common/utils/enum.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:chigua_app/env/environment_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/components/ad_banner/ad_banner.dart';
import '../../../common/http/api_service.dart';

// import 'package:media_kit/media_kit.dart';
// import 'package:media_kit_video/media_kit_video.dart';

class NewsDetails extends StatefulWidget {
  final String title;
  final int gossipId;
  const NewsDetails({super.key, required this.title, required this.gossipId});

  @override
  State<StatefulWidget> createState() => _NewsDetails();
}

class _NewsDetails extends State<NewsDetails> {
  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  final userService = Get.find<UserService>();
  bool loading = true;
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<bool> isLike = ValueNotifier(false);
  ValueNotifier<bool> isFavorites = ValueNotifier(false);
  ValueNotifier<String> defalutText = ValueNotifier('一起拍砖灌水');
  List<String> imageList = [];
  CommentSendModel params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  });
  ChiguaDetails cgInfo = ChiguaDetails.fromJson({});
  Future initdata() async {
    final details = await httpInstance.get<ChiguaDetails>(
        url: '/gossip/gossipInfo',
        queryMap: {'gossipId': widget.gossipId},
        complete: ChiguaDetails.fromJson);
    if (details != null) {
      cgInfo = details;
      isLike.value = details.isLike;
      isFavorites.value = details.isFavorites;
      userService.changefreeGossipWatches(details.freeGossipWatches);
      setState(() {
        loading = false;
      });
    }
  }

  //点赞
  void handleLike(bool like) async {
    await httpInstance.post(
      url: '/gossip/${like ? 'unLike' : 'like'}',
      body: {'gossipId': widget.gossipId},
    );
    isLike.value = !like;
  }

  //收藏
  void handleSc(bool favorites) async {
    await httpInstance.post(
      url: '/gossip/${favorites ? 'unFavorite' : 'favorite'}',
      body: {'gossipId': widget.gossipId},
    );
    isFavorites.value = !favorites;
  }

  //评论
  void handleComment() async {
    params.content = commTextController.text;
    if (params.content!.isEmpty && params.img == null) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    try {
      await httpInstance.post(
        url: '/gossip/saveComment',
        body: params.toJson(),
      );
      params = CommentSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      var isVIP = Get.find<UserService>().isVIP;
      EasyToast.show('评论成功${isVIP ? '' : '请等待审核'}');
      showComm.value = false;
      // ignore: empty_catches
    } catch (e) {}
    commTextController.text = '';
    focusNode.unfocus();
  }

  @override
  void initState() {
    params.gossipId = widget.gossipId;
    initdata();
    super.initState();
  }

  @override
  void dispose() {
    commTextController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  Widget _buildInputBtn() {
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.only(left: 16.w),
      width: 192.w,
      height: 36.w,
      decoration: BoxDecoration(
          color: COLOR.hexColor('#ededed'),
          borderRadius: BorderRadius.circular(18.w)),
      child: Text(
        '一起拍砖灌水',
        style: TextStyle(color: COLOR.hexColor('#908c9b'), fontSize: 12.w),
      ),
    ).onOpaqueTap(() {
      showComm.value = true;
      focusNode.requestFocus();
    });
  }

  Widget _buildInput() {
    return Container(
      width: 202.w,
      height: 36.w,
      alignment: Alignment.center,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          color: COLOR.hexColor('#ededed'),
          borderRadius: BorderRadius.circular(18.w)),
      child: ValueListenableBuilder(
          valueListenable: defalutText,
          builder: (context, value, child) {
            return TextField(
              focusNode: focusNode,
              maxLines: 1,
              style: TextStyle(color: Colors.black, fontSize: 13.w),
              controller: commTextController,
              onSubmitted: (value) {
                params.content = value;
                handleComment();
              },
              decoration: InputDecoration(
                  isCollapsed: true,
                  contentPadding: EdgeInsets.only(left: 16.w),
                  hintText: value,
                  hintStyle: TextStyle(
                      color: COLOR.hexColor('#908c9b'), fontSize: 12.w),
                  enabledBorder: const UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
                  focusedBorder: const UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
            );
          }),
    );
  }

  Widget _buildUnfocus() {
    return Expanded(
        child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Stack(
          children: [
            Image.asset(
              AppImagePath.home_comm,
              width: 24.w,
              height: 24.w,
            ).marginLeft(13.w).paddingTop(cgInfo.commentNum != null ? 5.w : 0),
            cgInfo.commentNum != null
                ? Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 5.w),
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(AppImagePath.home_c_bg))),
                      height: 9.w,
                      child: Text(
                        cgInfo.commentNum! > 99 ? '99+' : '0',
                        style: TextStyle(color: Colors.white, fontSize: 6.w),
                      ),
                    ))
                : const SizedBox.shrink()
          ],
        ),
        ValueListenableBuilder(
            valueListenable: isLike,
            builder: (context, value, child) {
              return Stack(
                children: [
                  Image.asset(
                    value ? AppImagePath.home_like_y : AppImagePath.home_like,
                    width: 24.w,
                    height: 24.w,
                  ).paddingTop(cgInfo.fakeLikes != null ? 5.w : 0),
                  cgInfo.fakeLikes != null
                      ? Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            decoration: const BoxDecoration(
                                image: DecorationImage(
                                    image: AssetImage(AppImagePath.home_c_bg))),
                            height: 9.w,
                            child: Text(
                              cgInfo.fakeLikes! > 99 ? '99+' : '0',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 6.w),
                            ),
                          ))
                      : const SizedBox.shrink()
                ],
              ).onOpaqueTap(() {
                handleLike(value);
              });
            }),
        ValueListenableBuilder(
            valueListenable: isFavorites,
            builder: (context, value, child) {
              return Image.asset(
                value ? AppImagePath.home_sc_y : AppImagePath.home_sc,
                width: 24.w,
                height: 24.w,
              ).onOpaqueTap(() {
                handleSc(value);
              });
            }),
        Image.asset(
          AppImagePath.home_share_b,
          width: 24.w,
          height: 24.w,
        ).onOpaqueTap(() {
          Get.toNamed(Routes.mine_earn_by_sharing);
        })
      ],
    ));
  }

  Widget _buildFocus() {
    return Expanded(
        child: Row(
      children: [
        Padding(padding: EdgeInsets.only(left: 12.w)),
        ImageComm(
          limit: 3,
          success: (v) {
            params.img = v;
          },
        ),
        Padding(padding: EdgeInsets.only(left: 16.w)),
        Image.asset(
          AppImagePath.home_send,
          width: 24.w,
          height: 24.w,
        ).onOpaqueTap(() {
          handleComment();
        }),
      ],
    ));
  }

  Widget _buildBottom() {
    final us = Get.find<UserService>().user;
    return ValueListenableBuilder(
        valueListenable: showComm,
        builder: (context, value, child) {
          return Column(
            children: [
              Offstage(
                offstage: value,
                child: const HotSearch(),
              ),
              Container(
                  height: value
                      ? 60.w
                      : kIsWeb
                          ? 94.w
                          : 70.w,
                  padding: EdgeInsets.only(
                      left: 16.w,
                      right: 16.w,
                      bottom: value
                          ? 0
                          : kIsWeb
                              ? 34.w
                              : 0),
                  color: Colors.white,
                  child: Row(
                    children: [
                      Visibility(
                        visible: value,
                        maintainState: true,
                        child: SizedBox(
                          width: 36.w,
                          height: 36.w,
                          child: CircleImage(
                            url: us.logo,
                          ),
                        ).padding(EdgeInsets.only(left: 6.w, right: 20.w)),
                      ),
                      Visibility(
                        visible: !value,
                        maintainState: true,
                        child: _buildInputBtn(),
                      ),
                      Visibility(
                        visible: value,
                        maintainState: true,
                        child: _buildInput(),
                      ),
                      value ? _buildFocus() : _buildUnfocus()
                    ],
                  ))
            ],
          );
        });
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text(widget.title),
      actions: [
        Row(
          children: [
            Image.asset(
              AppImagePath.home_share,
              width: 20.w,
              height: 20.w,
            ),
            Text(
              '分享',
              style:
                  TextStyle(color: COLOR.hexColor('#f7585f'), fontSize: 16.w),
            ).marginLeft(4.w),
          ],
        ).onOpaqueTap(() {
          Get.toNamed(Routes.mine_earn_by_sharing);
        }),
        Padding(padding: EdgeInsets.only(right: 16.w)),
      ],
    );
  }

  Widget _buildTitle() {
    return Row(
      children: [
        Text(
          '评论留言',
          style: TextStyle(
              color: COLOR.hexColor('#333333'),
              fontSize: 15.w,
              fontWeight: FontWeight.w600),
        ),
        Text(
          '（${cgInfo.commentNum ?? 0}）',
          style: TextStyle(
              color: COLOR.hexColor('#7c7c7c'),
              fontSize: 15.w,
              fontWeight: FontWeight.w600),
        )
      ],
    );
  }

  Widget _buildPostBn() {
    return Stack(
      children: [
        Container(
          alignment: Alignment.centerLeft,
          width: 368.w,
          height: 36.w,
          margin: EdgeInsets.only(top: 8.w, bottom: 30.w),
          padding: EdgeInsets.only(left: 16.w),
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
              color: COLOR.hexColor('#ededed'),
              borderRadius: BorderRadius.circular(18.w)),
          child: Text(
            '一起拍砖灌水',
            style: TextStyle(color: COLOR.hexColor('#908c9b')),
          ),
        ),
        Positioned(
            right: 0,
            top: 8.w,
            child: Image.asset(
              AppImagePath.home_post,
              height: 36.w,
            ))
      ],
    ).onOpaqueTap(() {
      showComm.value = true;
      focusNode.requestFocus();
    });
  }

  Widget _buildTimeAndWatchs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('${cgInfo.nickName}·${Utils.dateFmt(cgInfo.checkAt!, [
              'yyyy',
              '年',
              'mm',
              '月',
              'dd',
              '日'
            ])}'),
        Text('${Utils.numFmt(cgInfo.fakeWatchTimes!)}浏览'),
      ],
    ).padding(EdgeInsets.only(top: 10.w, bottom: 14.w));
  }

  Widget _buildTopic() {
    if (cgInfo.topic == null) return const SizedBox.shrink();
    return Wrap(
      children: cgInfo.topic!.map((v) {
        return Text(
          '#$v',
          style: TextStyle(
              color: COLOR.hexColor('#333'),
              fontSize: 16.w,
              height: 2.27,
              fontWeight: FontWeight.w600),
        ).onOpaqueTap(() {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => TopicDetails(
                        topic: v,
                      )));
        });
      }).toList(),
    );
  }

  Widget _buildClassify() {
    if (cgInfo.classify == null) return const SizedBox.shrink();
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.w,
      children: cgInfo.classify!.map((v) {
        return Container(
          height: 18.w,
          padding: EdgeInsets.only(left: 10.w, right: 10.w, top: 2.w),
          decoration: BoxDecoration(
              color: COLOR.hexColor('#fdeeef'),
              borderRadius: BorderRadius.circular(2.w)),
          child: Text(
            v,
            style: TextStyle(color: COLOR.hexColor('#333'), fontSize: 10.w),
          ),
        );
      }).toList(),
    ).padding(EdgeInsets.only(top: 2.w, bottom: 15.w));
  }

  Widget _buildContentText(String str) {
    return Text(
      str,
      style:
          TextStyle(color: COLOR.hexColor('#333'), fontSize: 15.w, height: 2.5),
    );
  }

  Widget _buildContentImg(String img) {
    return ImageView(
      img,
    ).onOpaqueTap(() {
      focusNode.unfocus();
      imageViewerSheet(img, imageList);
    }).marginTop(10.w);
  }

  Widget _buildContentVideo(video) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 368.w,
          height: 206.w,
          child: ImageView(
            video.coverImg ?? "",
          ).marginTop(10.w),
        ),
        Center(
            child: Image.asset(
          AppImagePath.home_play,
          width: 44.w,
          height: 44.w,
        ))
      ],
    ).onOpaqueTap(() {
      if (video == null) return;
      String playPath = Environment.buildAuthPlayUrlString(
        videoUrl: video.videoUrl,
        authKey: video.authKey,
        id: video.cdnRes!.id,
      );
      final ww = video!.width ?? 0;
      final w = ww == 0 ? 16.0 : ww;
      final hh = video!.height ?? 0;
      final h = hh == 0 ? 9.0 : hh;
      final asp = w / h;
      Get.toComonVideoPlay(url: playPath, asp: asp);
    });
  }

  Widget _buildContentRec(v) {
    return Container(
      color: COLOR.hexColor('#e1e1e1'),
      padding: EdgeInsets.all(5.w),
      margin: EdgeInsets.only(bottom: 10.w),
      child: Text(
        '${v.relatedObj!.title}',
        style: TextStyle(
            color: COLOR.hexColor('#3681ff'),
            fontSize: 15.w,
            fontWeight: FontWeight.w600),
      ),
    ).onOpaqueTap(() {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => NewsDetails(
                  title: cgInfo.classify!.isNotEmpty ? cgInfo.classify![0] : '',
                  gossipId: v.relatedObj!.targetId!)));
    });
  }

  Widget _buildContents() {
    if (cgInfo.contents == null) return const SizedBox.shrink();
    List<Widget> widgets = [];

    var datas = cgInfo.contents ?? [];
    for (var i in datas) {
      if (i.type == 0) {
        widgets.add(_buildContentText(i.text ?? ''));
      }
      if (i.type == 1 && i.images != null) {
        for (var v in i.images!) {
          imageList.add(v);
          widgets.add(_buildContentImg(v));
        }
      }
      if (i.type == 2) {
        widgets.add(_buildContentVideo(i.video));
      }
      if (i.type == 3) {
        widgets.add(_buildContentRec(i));
      }
    }

    return SliverList.builder(
        itemCount: widgets.length,
        itemBuilder: (context, index) {
          return widgets[index];
        });
  }

  Widget _buildRec() {
    var recommendGossip = cgInfo.recommendGossip;
    if (recommendGossip == null) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '瓜闻推荐',
          style: TextStyle(
              color: COLOR.hexColor('#333'),
              fontSize: 15.w,
              fontWeight: FontWeight.w600),
        ).marginBottom(16.w),
        NewsCell(
            data: recommendGossip,
            name: recommendGossip.classify!.isNotEmpty
                ? recommendGossip.classify![0]
                : '',
            isInfo: true)
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const BaseLoadingWidget();
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(
              child: CustomScrollView(
            slivers: [
              Text(
                '${cgInfo.title}',
                style: TextStyle(
                    color: COLOR.hexColor('#333333'),
                    fontSize: 20.w,
                    fontWeight: FontWeight.w600),
              ).sliver,
              _buildTimeAndWatchs().sliver,
              _buildTopic().sliver,
              _buildClassify().sliver,
              _buildContents(),
              _buildRec().sliver,
              const AdBanner(adress: AdApiType.TOP_BANNER)
                  .padding(EdgeInsets.only(top: 20.w, bottom: 20.w))
                  .sliver,
              _buildTitle().sliver,
              _buildPostBn().sliver,
              CommentList(
                  reply: (CommentSendModel v, String nick) {
                    defalutText.value = '回复@$nick';
                    params = v;
                    focusNode.requestFocus();
                  },
                  gossipId: widget.gossipId)
            ],
          ).padding(EdgeInsets.only(
                  left: 16.w, right: 16.w, top: 10.w, bottom: 0.w))),
          _buildBottom()
        ],
      ),
    ).onOpaqueTap(() {
      focusNode.unfocus();
    });
  }
}
