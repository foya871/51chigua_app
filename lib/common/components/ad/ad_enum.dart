/*
 * @Author: wdz
 * @Date: 2025-07-28 16:02:59
 * @LastEditTime: 2025-07-29 11:01:01
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /51chigua_app/lib/common/components/ad/ad_enum.dart
 */
/// 广告类型枚举
enum AdApiType {
  INVALID(""),
  START("START"), // 启动页 100 (750*1624/750*806/ 750*533)
  START_POP_UP("START_POP_UP"), // 启动弹框 200 (660*300)
  INDEX_POP_ICON("INDEX_POP_ICON"), // 弹窗九宫格图标  300 (150*150)
  NAV_ICON("NAV_ICON"), // 福利图标广告 600 (150*150)
  FLOATING_ICON_BOTTOM_RIGHT(
      "FLOATING_ICON_BOTTOM_RIGHT"), // 悬浮图标文字广告 1500 (150*150)
  INSERT_IMAGE("INSERT_IMAGE"), // 插入广告  ("710*200")
  INSERT_ICON("INSERT_ICON"), // 插入图标广告 1700 (150*150)
  ONE_COLUMN_WATERFALL_VERTICAL(
      "ONE_COLUMN_WATERFALL_VERTICAL"), // 单列瀑布流横版广告 1100 (710*400)
  LONG_VIDEO_PLAY_START("LONG_VIDEO_PLAY_START"), // 播放页开头广告 1200 (750*460)
  LONG_VIDEO_PAUSE("LONG_VIDEO_PAUSE"), // 播放页暂停广告 1600 (348*196)
  TOP_BANNER("TOP_BANNER"), // 顶部横幅广告 1800 (710*400)
  VIDEO_COMMENT_TEXT("VIDEO_COMMENT_TEXT"), // 视频评论区文字广告 2000
  PLAY_PAGE_THUMBNAIL("PLAY_PAGE_THUMBNAIL"), // 播放页小图 2100 (300*60)
  TOP_VERTICAL_BANNER("TOP_VERTICAL_BANNER"), // 顶部竖版banner 1200 ("230*320")
  COMMENT_TEXT("COMMENT_TEXT"), // 评论区文字广告 2000

  ;

  final String name;

  const AdApiType(this.name);
}

///广告展示类型
enum AdShowType {
  single("single"), // 单个广告
  multiple("multiple"), // 多个广告
  insert("insert"), // 插入广告
  ;

  final String type;

  const AdShowType(this.type);
}
