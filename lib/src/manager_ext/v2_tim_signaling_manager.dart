/// V2Tim 信令管理器 - 提供信令相关功能 (OpenIM 不支持，留空实现)

import 'dart:async';
import '../../flutter_openim_sdk.dart';
import '../models_ext/v2_tim_models.dart';
import '../models_ext/v2_tim_callbacks.dart';

/// V2TimSignalingManager - 信令管理器 (OpenIM 不支持)
class V2TimSignalingManager {
  /// 邀请某个人
  Future<V2TimValueCallback<String>> invite({
    required String invitee,
    required String data,
    bool onlineUserOnly = false,
    V2TimOfflinePushInfo? offlinePushInfo,
    int timeout = 30,
  }) async {
    // OpenIM 不支持信令，返回错误
    return V2TimValueCallback.fail(-1, 'Signaling not supported: OpenIM does not support signaling feature');
  }
  
  /// 邀请群内的某些人
  Future<V2TimValueCallback<String>> inviteInGroup({
    required String groupID,
    required List<String> inviteeList,
    required String data,
    bool onlineUserOnly = false,
    int timeout = 30,
  }) async {
    // OpenIM 不支持信令，返回错误
    return V2TimValueCallback.fail(-1, 'Signaling not supported: OpenIM does not support signaling feature');
  }
  
  /// 取消邀请
  Future<V2TimCallback> cancel({
    required String inviteID,
    String? data,
  }) async {
    // OpenIM 不支持信令，返回错误
    return V2TimCallback.fail(-1, 'Signaling not supported: OpenIM does not support signaling feature');
  }
  
  /// 接收方接受邀请
  Future<V2TimCallback> accept({
    required String inviteID,
    String? data,
  }) async {
    // OpenIM 不支持信令，返回错误
    return V2TimCallback.fail(-1, 'Signaling not supported: OpenIM does not support signaling feature');
  }
  
  /// 接收方拒绝邀请
  Future<V2TimCallback> reject({
    required String inviteID,
    String? data,
  }) async {
    // OpenIM 不支持信令，返回错误
    return V2TimCallback.fail(-1, 'Signaling not supported: OpenIM does not support signaling feature');
  }
  
  /// 获取信令信息
  V2TimSignalingInfo? getSignalingInfo({
    required V2TimMessage msg,
  }) {
    // OpenIM 不支持信令，返回 null
    return null;
  }
  
  /// 添加信令监听
  Future<V2TimCallback> addSignalingListener({
    required V2TimSignalingListener listener,
  }) async {
    // OpenIM 不支持信令，返回错误
    return V2TimCallback.fail(-1, 'Signaling not supported: OpenIM does not support signaling feature');
  }
  
  /// 移除信令监听
  Future<V2TimCallback> removeSignalingListener({
    V2TimSignalingListener? listener,
  }) async {
    // OpenIM 不支持信令，返回错误
    return V2TimCallback.fail(-1, 'Signaling not supported: OpenIM does not support signaling feature');
  }
}

// ============ 信令相关类 (留空实现) ============

/// V2Tim 信令监听器
abstract class V2TimSignalingListener {
  /// 收到邀请
  void onReceiveNewInvitation(String inviteID, String inviter, String groupID, List<String> inviteeList, String data) {}
  
  /// 被邀请者接受邀请
  void onInviteeAccepted(String inviteID, String invitee, String data) {}
  
  /// 被邀请者拒绝邀请
  void onInviteeRejected(String inviteID, String invitee, String data) {}
  
  /// 邀请被取消
  void onInvitationCancelled(String inviteID, String inviter, String data) {}
  
  /// 邀请超时
  void onInvitationTimeout(String inviteID, List<String> inviteeList) {}
}

/// V2Tim 信令信息
class V2TimSignalingInfo {
  String? inviteID;
  String? groupID;
  String? inviter;
  List<String>? inviteeList;
  String? data;
  int? timeout;
  int? actionType;
  
  V2TimSignalingInfo({
    this.inviteID,
    this.groupID,
    this.inviter,
    this.inviteeList,
    this.data,
    this.timeout,
    this.actionType,
  });
}