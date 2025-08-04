part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiCheckIn on _Api {
  // 签到信息查询
  Future<UserCheckInResp?> fetchCheckInInfo() async {
    try {
      final resp = await httpInstance.get(
        url: 'checkin/info',
        complete: UserCheckInResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 签到
  Future<CheckInRewardModel?> doCheckIn() async {
    try {
      final resp = await httpInstance.post(
        url: 'checkin/do',
        complete: CheckInRewardModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 领取红包
  Future<ReceiveHbResp?> receiveCheckInHongBao() async {
    try {
      final resp = await httpInstance.post(
        url: 'checkin/receiveHb',
        complete: ReceiveHbResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 领取签到(邀请)奖励
  Future<bool?> receiveCheckInReward({required String rewardId}) async {
    try {
      logger.d('rewardId $rewardId');
      await httpInstance.post(
        url: 'checkin/receiveReward',
        body: {'rewardId': rewardId},
      );
      return true;
    } catch (e) {
      return null;
    }
  }
}
