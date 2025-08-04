/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-31 10:44:07
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-29 11:01:15
 * @FilePath: /51chigua_app/lib/app/pages/player/views/av_comment_list.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:chigua_app/app/model/comment/comment_dynamic_model.dart';
import 'package:chigua_app/app/model/comment/comment_video_send_model.dart';
import 'package:chigua_app/common/components/ad/ad_enum.dart';
import 'package:chigua_app/common/components/ad/ad_info_model.dart';
import 'package:chigua_app/common/components/ad/ad_utils.dart';

import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:chigua_app/common/utils/extension.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'av_comment_cell.dart';

class AvCommentList extends StatefulWidget {
  final Function(CommentVideoSendModel, String) reply;
  final int videoId;
  final int? parentId;
  final bool? hasMore;
  const AvCommentList(
      {super.key,
      required this.reply,
      required this.videoId,
      this.parentId,
      this.hasMore = true});

  @override
  State<StatefulWidget> createState() => _AvCommentListState();
}

class _AvCommentListState extends State<AvCommentList> {
  final PagingController<int, CommentDynamicModel> _pagingController =
      PagingController(firstPageKey: 1);
  final _pageSize = 30;

  /// 初始化数据
  Future _initListData(int pageKey) async {
    List<CommentDynamicModel>? comm =
        await httpInstance.get<CommentDynamicModel>(
            url: 'video/commentList',
            queryMap: {
              'pageSize': _pageSize,
              'page': pageKey,
              'videoId': widget.videoId,
              'parentId': widget.parentId
            },
            complete: CommentDynamicModel.fromJson);
    if (comm == null) return;
    if (pageKey == 1) {
      var list = adHelper.getAdLoadInOrder(AdApiType.COMMENT_TEXT);
      // if (list.isEmpty) {
      //   for (var i = 0; i < 10; i++) {
      //     list.add(AdInfoModel.test());
      //   }
      // }
      if (list.isNotEmpty) {
        for (var element in list) {
          comm.insert(
            list.indexOf(element),
            CommentDynamicModel.modelFromAd(element),
          );
        }
      }
    }
    final isLastPage = comm.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(comm);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(comm, nextPageKey as int?);
    }
  }

  @override
  initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PagedSliverList(
      pagingController: _pagingController,
      builderDelegate: PagedChildBuilderDelegate<CommentDynamicModel>(
        noMoreItemsIndicatorBuilder: (_) {
          return const NoMore();
        },
        noItemsFoundIndicatorBuilder: (_) {
          return const NoData();
        },
        itemBuilder: (context, value, index) {
          return AvCommentCell(
            reply: (CommentVideoSendModel v, String nick) {
              widget.reply(v, nick);
            },
            comment: value,
            hasMore: widget.hasMore,
          ).marginBottom(30.w);
        },
      ),
    );
  }
}
