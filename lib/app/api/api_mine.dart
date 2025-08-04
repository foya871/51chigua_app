part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiMine on _Api {
  ///获取商务联系方式(官方商务、联系官方)
  Future<OfficialCommunityModel?> getBusinessInfo() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/getBusinessInfo',
        complete: OfficialCommunityModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///系统公共(需要获取里面的精品应用--appCenterUrl)
  Future<AnnouncementModel?> getAppUrl() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/ann',
        complete: AnnouncementModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///系统公共(需要获取里面的精品应用--appCenterUrl)
  Future<String> getRecommendH5Url() async {
    try {
      final response = await httpInstance.get(
        url: 'url/recommend/getH5Url',
      );
      String url = response['url'];
      return url;
    } catch (e) {
      return "";
    }
  }

  ///获取通知消息
  ///[informationType] 4:评论  5:粉丝  6:点赞  7订阅  不传全部
  Future<List<MessageConterModel>> getMessagess(
      {int? informationType, required int page}) async {
    try {
      List<MessageConterModel> response = await httpInstance.get(
          url: 'information/user/notice',
          queryMap: {
            'informationType': informationType,
            'page': page,
            'pageSize': 20,
          },
          complete: MessageConterModel.fromJson);
      return response;
    } catch (e) {
      return [];
    }
  }

  ///消息通知--联系官方(广告招租)
  Future<List<AdvertisementForRentModel>>
      getMessagessAdvertisementForRent() async {
    try {
      List<AdvertisementForRentModel> response = await httpInstance.get(
        url: 'ad/rental/list',
        complete: AdvertisementForRentModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///用户注册||用户登陆
  ///[isRegister] true 注册   false 登陆
  Future<UserInfo?> userRegisterLogin({
    required isRegister,
    required String account,
    required String password,
  }) async {
    try {
      final response = await httpInstance.post(
        url: isRegister ? 'user/register' : 'user/account/login',
        body: {
          'account': account,
          'password': password,
        },
        complete: UserInfo.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///修改用户信息
  Future<UserInfo?> modifyUserInformation({
    String? logo,
    String? nickName,
  }) async {
    try {
      final response = await httpInstance.post(
        url: 'user/modify/info',
        body: {
          "logo": logo,
          "nickName": nickName,
        },
        complete: UserInfo.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///获取个人动态
  ///[status] 1-审核中，2-审核通过，3-审核拒绝
  Future<List<CommunityModel>> getDynamicStatus({
    required int userId,
    required int type,
    required int page,
    required int pageSize,
    int? status,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/person/list',
        queryMap: {
          'userId': userId,
          'type': type,
          'page': page,
          'status': status,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///关注
  Future<List<FansFollowerModel>> getFollowers({required int page}) async {
    try {
      List<FansFollowerModel> response = await httpInstance.get(
        url: 'user/attentionList',
        queryMap: {
          'page': page,
          'pageSize': 20,
        },
        complete: FansFollowerModel.fromJson,
      );

      return response;
    } catch (e) {
      return [];
    }
  }

  ///粉丝
  Future<List<FansFollowerModel>> getFans({required int page}) async {
    try {
      List<FansFollowerModel> response = await httpInstance.get(
          url: 'user/fansList',
          queryMap: {
            'page': page,
            'pageSize': 20,
          },
          complete: FansFollowerModel.fromJson);

      return response;
    } catch (e) {
      return [];
    }
  }

  ///关注
  Future<bool> follwers({required int toUserId}) async {
    try {
      final response = await httpInstance.post(
        url: 'user/attention',
        body: {'toUserId': toUserId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///取消关注
  Future<bool> follwersCancel({required int toUserId}) async {
    try {
      final response = await httpInstance.post(
        url: 'user/attention/cancel',
        body: {'toUserId': toUserId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///我的订阅
  Future<List<BalanceDetailsModel>> getBalanceDetails(
      {required int page}) async {
    try {
      List<BalanceDetailsModel> response = await httpInstance.get(
        url: 'tran/view/list',
        queryMap: {
          'page': page,
          'pageSize': 20,
        },
        complete: BalanceDetailsModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///我的订阅
  Future<List<MySubscribeModel>> getMySubscribe() async {
    try {
      List<MySubscribeModel> response = await httpInstance.get(
        url: 'bloggerSubscribe/getMySubscribe',
        complete: MySubscribeModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///获取订阅配置
  Future<SubscribeConfigModel?> getSubscribeConfig(
      {required int userId}) async {
    try {
      final response = await httpInstance.get(
        url: 'bloggerSubscribe/getSubscribeConfig',
        queryMap: {"userId": userId},
        complete: SubscribeConfigModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///订阅
  Future<bool> startSubscribe({
    required int type,
    required int userId,
  }) async {
    try {
      final response = await httpInstance.post(
        url: 'bloggerSubscribe/subscribe',
        body: {
          "type": type,
          "userId": userId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///我的喜欢--视频
  Future<List<VideoBaseModel>> getVideoLikes({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<VideoBaseModel> response = await httpInstance.get(
        url: 'video/userLikes',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///我的喜欢--吃瓜
  Future<List<ChiguaBaseModel>> getGossipLikes({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<ChiguaBaseModel> response = await httpInstance.get(
          url: 'gossip/userFavorite',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: ChiguaBaseModel.fromJson);
      return response;
    } catch (e) {
      return [];
    }
  }

  ///我的喜欢--动态
  Future<List<CommunityModel>> getDynamicLikes({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<CommunityModel> response = await httpInstance.get(
          url: 'community/dynamic/userFavorite',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: CommunityModel.fromJson);
      return response;
    } catch (e) {
      return [];
    }
  }

  ///我的喜欢--漫画
  Future<List<ComicsBaseModel>> getComicsLikes({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<ComicsBaseModel> response = await httpInstance.get(
          url: 'comics/like/list',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: ComicsBaseModel.fromJson);
      return response;
    } catch (e) {
      return [];
    }
  }

  ///购买视频记录
  Future<List<VideoBaseModel>> getBuyVideoRecord({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<VideoBaseModel> response = await httpInstance.get(
        url: 'video/userPurVideo',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///购买游戏记录
  Future<List<AdultGameModel>> getBuyGameRecord({required int page}) async {
    try {
      List<AdultGameModel> response = await httpInstance.get(
        url: 'adultgame/getBuyGameRecord',
        queryMap: {
          "page": page,
          "pageSize": 10,
        },
        complete: AdultGameModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///获取用户观看记录--视频
  ///[searchType] 1-视频，2-帖子，3-吃瓜 4-动漫
  ///[complete] 解析函数
  Future<List<T>> getUserWatchRecords<T>({
    required int searchType,
    required int page,
    required T Function(Map<String, dynamic>) complete,
  }) async {
    try {
      final response = await httpInstance.get(
        url: "user/getUserWatchRecordList",
        queryMap: {
          "searchType": searchType,
          "page": page,
          "pageSize": 20,
        },
        complete: complete,
      );
      return response;
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///获取用户观看记录--吃瓜
  ///[searchType] 1-视频，2-帖子，3-吃瓜 4-动漫
  Future<List<ChiguaBaseModel>> getUserWatchRecordsChiGua(
      {required int searchType, required int page}) async {
    try {
      List<ChiguaBaseModel> response = await httpInstance.get(
        url: "user/getUserWatchRecordList",
        queryMap: {
          "searchType": searchType,
          "page": page,
          "pageSize": 20,
        },
        complete: ChiguaBaseModel.fromJson,
      );
      return response;
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///获取用户观看记录--动漫
  ///[searchType] 1-视频，2-帖子，3-吃瓜 4-动漫
  Future<List<VideoBaseModel>> getUserWatchRecordsComics(
      {required int searchType, required int page}) async {
    try {
      List<VideoBaseModel> response = await httpInstance.get(
        url: "user/getUserWatchRecordList",
        queryMap: {
          "searchType": searchType,
          "page": page,
          "pageSize": 20,
        },
        complete: VideoBaseModel.fromJson,
      );
      return response;
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///会员卡列表
  Future<List<VipCardModel>> getVipCards() async {
    try {
      List<VipCardModel> response = await httpInstance.get(
        url: 'user/vip/card/list',
        complete: VipCardModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///金币列表
  Future<List<GoldModel>> getGoldCards() async {
    try {
      List<GoldModel> response = await httpInstance.get(
        url: 'user/gold/card/list',
        complete: GoldModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///0元购商品
  Future<List<ZeroPurchaseModel>> getZeroPurchase() async {
    try {
      List<ZeroPurchaseModel> response = await httpInstance.get(
        url: 'user/getGoodsList',
        complete: ZeroPurchaseModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///获取用户挑战信息
  Future<UserChallengeInfoModel?> getUserChallenge() async {
    try {
      final response = await httpInstance.get(
        url: 'challenge/getUserChallenge',
        complete: UserChallengeInfoModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///已完成的通告，跑马灯效果
  Future<ChallengeCompletionNoticeModel?> getUserCompleteds() async {
    try {
      final response = await httpInstance.get(
        url: 'challenge/getUserCompletedList',
        complete: ChallengeCompletionNoticeModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///  消耗一次挑战机会
  Future<bool> consumeChallengeNum() async {
    try {
      final response = await httpInstance.post(
        url: 'challenge/consumeChallengeNum',
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///查看今日挑战详情
  Future<UserChallengeTaskModel?> getChallengeDetails() async {
    try {
      final response = await httpInstance.get(
        url: 'challenge/getChallengeDetails',
        complete: UserChallengeTaskModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///补签
  ///[recordId] 补签id
  ///[price] 价格
  ///[type] 补签类型：1-金币 2-次数
  Future<bool> supplementSignIn({
    required int recordId,
    required int type,
    int? price,
  }) async {
    try {
      final response = await httpInstance.post(
        url: 'challenge/supplementSignIn',
        body: {
          "recordId": recordId,
          "price": price,
          "type": type,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///卡券列表
  Future<List<CardsPackModel>> getCardCoupons() async {
    try {
      List<CardsPackModel> response = await httpInstance.get(
        url: 'user/getCardCouponsList',
        complete: CardsPackModel.fromJson,
      );
      return response;
    } catch (e) {
      logger.d(e);
      return [];
    }
  }

  ///购买卡券
  Future<bool> cardCoupons({required int couponsId}) async {
    try {
      await httpInstance.post(
        url: 'tran/pur/cardCoupons',
        body: {
          'couponsId': couponsId,
        },
      );
      return true;
    } catch (e) {
      logger.d(e);
      return false;
    }
  }

  ///获取分享链接
  Future<ShareRespModel?> getShareLink() async {
    final response = await httpInstance.get(
      url: 'user/shared/link',
      queryMap: {},
      complete: ShareRespModel.fromJson,
    );
    return response;
  }

  ///加群开车
  Future<List<OfficialCommunityModel>> getOfficialCommunity() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/group/list',
        complete: OfficialCommunityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }
}
