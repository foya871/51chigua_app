import 'dart:async';

import 'package:chigua_app/common/assets/assets.dart';

typedef ValueCallback<T> = void Function(T);
typedef FutureOrValueCallback<T, F> = FutureOr<F> Function(T);
typedef FutureOrValueCallback2<T, T1, F> = FutureOr<F> Function(T, T1);
typedef FutureOrPredicate = FutureOr<bool?> Function();

// 视频排序
typedef VideoSortType = int;

abstract class VideoSortTypeEnum {
  static const VideoSortType none = 0;
  static const VideoSortType mostPlayed = 1; // 最多观看(播放)
  static const VideoSortType latest = 2; // 最近更新
  static const VideoSortType mostFav = 3; // 最多收藏
}

enum VideoLayout { small, big }

typedef ClassifyMark = int;

typedef ClassifyVideoType = int;

abstract class CliassifyVideoTypeEnum {
  static const ClassifyVideoType none = 0;
  static const ClassifyVideoType horzontal = 1; // 每行2个(横版)
  static const ClassifyVideoType vertical = 2; // 每行3个(竖版)
}

// home的tab 类型
typedef ShiPinClassifyType = int;

abstract class ShiPinClassifyTypeEnum {
  static const ShiPinClassifyType none = -1;
  // 普通
  static const ShiPinClassifyType general = 0;
  // 喜欢
  static const ShiPinClassifyType xiHuan = 1;
  // 推荐
  static const ShiPinClassifyType tuiJian = 2;
  // 每日折扣
  static const ShiPinClassifyType discount = 3;
  // 最新
  static const ShiPinClassifyType latest = 4;
  // 频道
  static const ShiPinClassifyType stations = 5;

  // // 视频列表(没有排序选择)-最新
  // static const HomeClassifyType vidoesByLatest = 2;
  // // 频道列表
  // static const HomeClassifyType stations = 3;
  // // 网黄
  // static const HomeClassifyType contentWh = 4;
  // // 视频列表(排序选择)+合集
  // static const HomeClassifyType videosWithSortingAndCollections = 5;
  // // 频道列表+合集
  // static const HomeClassifyType stationsWithCollections = 6;
  // // 频道列表+禁区
  // static const HomeClassifyType stationsByJinQu = 7;
}

enum StationDetailStyle { none, h2, v3, h1Rank }

// 频道样式
typedef StationType = int;

abstract class StationTypeEnum {
  static const StationType none = 0;
  static const StationType h2WithHead = 1; // 第一个单独占一行，其余每行显示2个
  static const StationType h2 = 2; // 横版4宫格，每行显示2个（两行,4个）
  static const StationType interestTag = 3; // 兴趣标签 样式同h2WithHead(详情页不同)
  static const StationType h2_3 = 4; // 横版6宫格，同h2 (三行,6个)
  static const StationType v3 = 5; // 竖版6宫格，每行显示3个
  static const StationType contentAvPortrait = 6; // 女优头像
  static const StationType contentWhPortrait = 7; // 网黄头像
  static const StationType h2WithRank = 8; // 排行榜
  static const StationType episodeVideo = 9; // 新番预告
  static const StationType videoCollection = 10; // 合集

  // 是否是内容号的station
  static bool isContentWhPortrait(StationType type) =>
      type == contentWhPortrait;
  static bool isContentAvPortrait(StationType type) =>
      type == contentAvPortrait;
  // 是否是排行榜
  static bool isRank(StationType type) => type == h2WithRank;
  static bool isEpisodeVideo(StationType type) => type == episodeVideo;
  static bool isVideoCollection(StationType type) => type == videoCollection;
  // 是否是兴趣标签
  static bool isInterestTag(StationType type) => type == interestTag;
  // 详情页是否使用横版样式
  static StationDetailStyle getDetailStyle(StationType type) {
    if (type == none) {
      return StationDetailStyle.none;
    } else if (type == v3) {
      return StationDetailStyle.v3;
    } else if (type == h2WithRank) {
      return StationDetailStyle.h1Rank;
    } else {
      return StationDetailStyle.h2;
    }
  }

  //换一换pageSize
  static int pageSize(StationType type) {
    return switch (type) {
      h2WithHead => 5,
      h2 => 4,
      interestTag => 5,
      h2_3 => 6,
      v3 => 6,
      h2WithRank => 4,
      _ => 0,
    };
  }
}

// 内容号类型
typedef ContentActressType = int;

abstract class ContentTypeActressEnum {
  static const ContentActressType none = 0;
  static const ContentActressType av = 1; // 女优
  static const ContentActressType wh = 2; // 网黄
}

typedef MainTabName = String;

abstract class MainTabNameEnum {
  static const MainTabName tab1 = 'tab1';
  static const MainTabName tab2 = 'tab2';
  static const MainTabName tab3 = 'tab3';
  static const MainTabName tab4 = 'tab4';
  static const MainTabName tab5 = 'tab5';
  static const MainTabName tab6 = 'tab6';
}

typedef AiTabName = String;

abstract class AiTabNameEnum {
  static const AiTabName index = 'index';
  static const AiTabName clothOff = 'clothOff';
  static const AiTabName faceImage = 'faceImage';
  static const AiTabName faceVideo = 'faceVideo';
  static const AiTabName faceCustom = 'faceCustom';
  static const AiTabName clothCustom = 'clothCustom';
}

typedef PaymentType = String;

abstract class PaymentTypeEnum {
  static const PaymentType none = '';
  static const PaymentType balance = '0001';
  static const PaymentType alipay = '1001';
  static const PaymentType wechat = '1002';
  static const PaymentType unionPay = '1003';

  static bool isBalance(PaymentType payment) => payment == balance;
  static bool isAlipay(PaymentType payment) => payment == alipay;
  static bool isWechat(PaymentType payment) => payment == wechat;
  static bool isUnionPay(PaymentType payment) => payment == unionPay;

  static RechType toRechType(PaymentType payment) => switch (payment) {
        balance => RechTypeEnum.balance,
        alipay => RechTypeEnum.alipay,
        wechat => RechTypeEnum.wechat,
        unionPay => RechTypeEnum.unionPay,
        _ => RechTypeEnum.balance,
      };
}

typedef RechType = int;

abstract class RechTypeEnum {
  static const RechType balance = 0; // 余额
  static const RechType alipay = 1; // 支付宝
  static const RechType wechat = 2; // 微信
  static const RechType unionPay = 3; // 云闪付
}

typedef PurType = int;

abstract class PurTypeEnum {
  static const PurType vip = 2;
  static const PurType gold = 3;
  static const PurType ticket = 4;
  static const PurType aiVip = 5;
  static const PurType groupBuy = 5;
}

typedef VideoTypeEnum = int;

///视频类型：0-普通视频 1-VIP视频 2-付费视频
abstract class VideoTypeValueEnum {
  // ignore: constant_identifier_names
  static const VideoTypeEnum Commmon = 0;
  // ignore: constant_identifier_names
  static const VideoTypeEnum VIP = 1;
  // ignore: constant_identifier_names
  static const VideoTypeEnum Pay = 2;
}

///不能关于原因 1-无次数 2-需要付费 3-需要vip 4-无粉丝团门票
typedef VideoReasonTypeEnum = int;

abstract class VideoReasonTypeValueEnum {
  // ignore: constant_identifier_names
  static const VideoReasonTypeEnum HaveNoTimes = 1;
  // ignore: constant_identifier_names
  static const VideoReasonTypeEnum NeedPay = 2;
  // ignore: constant_identifier_names
  static const VideoReasonTypeEnum VIP = 3;
}

///关联视频描述类型: 1-点击观看原片 2-点击观看解说版
typedef RSVideoDescType = int;

abstract class RSVideoDescTypeValueEnum {
  // ignore: constant_identifier_names
  static const RSVideoDescType original = 1;
  // ignore: constant_identifier_names
  static const RSVideoDescType speak = 2;
}

// 博主性别
typedef UserGenderType = int;

abstract class UserGenderTypeEnum {
  static const UserGenderType none = 0;
  static const UserGenderType female = 1; // 女
  static const UserGenderType male = 2; // 男
  static const UserGenderType third = 3; // 中性
}

// coverImgMark
typedef CoverImgMark = int;

abstract class CoverImgMarkEnum {
  static const CoverImgMark none = 0;
  static const CoverImgMark zhCaption = 1; // 中字
  static const CoverImgMark wuMa = 2; // 无码
}

// 视频Mark
typedef VideoMarkType = int;

abstract class VideoMarkTypeEnum {
  static const VideoMarkType none = 0;
  static const VideoMarkType long = 1; // 长视频
  static const VideoMarkType short = 2; // 短视频
}

typedef UserUpType = int;

///博主类型 1普通up 2-明星 3-出品方
abstract class UserUpTypeEnum {
  static const UserUpType common = 1;
  static const UserUpType star = 2;
  static const UserUpType producer = 3;
}

typedef VipType = int;

/// VIP 类型
abstract class VipTypeEnum {
  static const VipType none = 0;
  // static const VipType  trial = 1; // 体验
  // static const VipType  qianWang = 2;
  // static const VipType lld = 5; // 萝莉岛
  static const VipType max = 8; // 至尊
}

/// AI绘画tab页样式
typedef AiDrawPromptShowType = int;

abstract class AiDrawPromptShowTypeEnum {
  static const AiDrawPromptShowType none = 0;
  static const AiDrawPromptShowType text = 1; // warp text
  static const AiDrawPromptShowType image = 2; // 一排三个图片
}

// AI 脱衣类型
typedef AiClothType = int;

abstract class AiClothTypeEnum {
  static const AiClothType none = 0;
  static const AiClothType shangYi = 1; // 掀起上衣
  static const AiClothType biJiNi = 2; // 比基尼
  static const AiClothType shaQun = 3; // 透明纱裙
  static const AiClothType qiPao = 4; // 透明旗袍
}

// AI 换脸
typedef AiFaceClassifyType = int;

abstract class AiFaceClassifyTypeEnum {
  static const AiFaceClassifyType none = 0;
  static const AiFaceClassifyType image = 1; // 图片
  static const AiFaceClassifyType video = 2; // 视频
}

// AI 申诉状态
typedef AiAppealType = int;

abstract class AiAppealTypeEnum {
  static const AiAppealType none = 0; //未申诉
  static const AiAppealType appeal = 1; // 申诉
  static const AiAppealType repainting = 2; // 重绘中
  static const AiAppealType repaintOk = 3; // 重绘完成
  static const AiAppealType reapintFail = 4; // 重绘失败
  static const AiAppealType reject = 5; // 驳回
  static const AiAppealType kf = 6; // 转人工处理
  static const AiAppealType kfDone = 7; // 人工完成

  static String name(AiAppealType? type) => switch (type) {
        none => '申诉', // 这里状态是未申诉，显示为申诉
        appeal => '申诉中',
        repainting => '重绘中',
        repaintOk => '完成',
        reapintFail => '失败',
        reject => '驳回',
        kf => '人工处理',
        kfDone => '',
        _ => ''
      };
}

// 服务器有4种状态, 前端只有3种状态
enum AiRecordClientStatus { none, making, success, error }

// AI 记录状态
typedef AiRecordStatus = String;

abstract class AiRecordStatusEnum {
  static const AiRecordStatus none = '';
  static const AiRecordStatus send = 'send'; // 发送中
  static const AiRecordStatus received = 'received'; // 处理中
  static const AiRecordStatus success = 'success'; // 成功
  static const AiRecordStatus error = 'error'; // 失败

  static AiRecordClientStatus to(AiRecordStatus status) {
    return switch (status) {
      send => AiRecordClientStatus.making,
      received => AiRecordClientStatus.making,
      success => AiRecordClientStatus.success,
      error => AiRecordClientStatus.error,
      _ => AiRecordClientStatus.none,
    };
  }
}

// AI消耗类型
enum AiCostType { fail, num, gold }

//会员标识
abstract class VipResourceEnum {
  static String getResource(int type) {
    return type == 2
        ? Assets.shallowNetwork
        : type == 5
            ? Assets.loliIsland
            : Assets.supremeCard;
  }
}

// 签到奖励状态
typedef CheckInRewardStatus = int;

abstract class CheckInRewardStatusEnum {
  static const CheckInRewardStatus none = -99;
  static const CheckInRewardStatus notGranted = -1; // 未发放
  static const CheckInRewardStatus granted = 0; // 待领取
  static const CheckInRewardStatus received = 1; // 已兑换
}
