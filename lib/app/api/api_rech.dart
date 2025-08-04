/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 20:26:38
 * @LastEditTime: 2024-11-20 16:21:03
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/api/api_rech.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiRech on _Api {
  // 获取支付链接
  Future<RechargeResp?> submitRecharge(RechargeRequestModel req) async {
    try {
      final resp = await httpInstance.post(
        url: 'rech/sumbit',
        body: req.toJson(),
        complete: RechargeResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
