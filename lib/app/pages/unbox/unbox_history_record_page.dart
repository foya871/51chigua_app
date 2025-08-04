import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/community/archive_model.dart';
import 'package:chigua_app/app/pages/unbox/unbox_record_cell.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/common/components/no_more/no_more.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class UnboxHistoryRecordPage extends StatefulWidget {
  const UnboxHistoryRecordPage({super.key});

  @override
  State createState() => _UnboxHistoryRecordPageState();
}

class _UnboxHistoryRecordPageState extends State<UnboxHistoryRecordPage> {
  final _pageSize = 40;
  final PagingController<int, ArchiveModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<ArchiveModel>? result = await Api.getArchiveRecord(
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedListView<int, ArchiveModel>(
          padding: EdgeInsets.only(top: 0.w),
          addAutomaticKeepAlives: true,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<ArchiveModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return UnboxRecordCell(model: item);
            },
          ),
        ),
      ),
    );
  }
}
