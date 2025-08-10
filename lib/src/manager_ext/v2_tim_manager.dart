/// V2Tim 管理器 - 提供 Tencent Cloud Chat SDK 兼容的管理器接口
///
/// 这个文件是所有 V2Tim 管理器的入口点
/// 通过 V2TIMManager 单例访问所有功能

import 'dart:async';
import 'dart:convert';
import '../../flutter_openim_sdk.dart';
import '../models_ext/v2_tim_models.dart';
import '../models_ext/v2_tim_callbacks.dart';
// 注意：这些导入在编译时会被添加
// import 'v2_tim_message_manager.dart';
// import 'v2_tim_group_manager.dart';
// import 'v2_tim_conversation_manager.dart';
// import 'v2_tim_friendship_manager.dart';
// import 'v2_tim_offline_push_manager.dart';
// import 'v2_tim_signaling_manager.dart';
import 'openim_api_wrapper.dart';

/// V2TIMManager - 主管理器
class V2TIMManager {
  static final V2TIMManager _instance = V2TIMManager._internal();
  factory V2TIMManager() => _instance;
  V2TIMManager._internal();

  /// 获取单例
  static V2TIMManager get instance => _instance;

  // 子管理器
  late final V2TimMessageManager _messageManager = V2TimMessageManager();
  late final V2TimGroupManager _groupManager = V2TimGroupManager();
  late final V2TimConversationManager _conversationManager =
      V2TimConversationManager();
  late final V2TimFriendshipManager _friendshipManager =
      V2TimFriendshipManager();
  late final V2TimOfflinePushManager _offlinePushManager =
      V2TimOfflinePushManager();
  late final V2TimSignalingManager _signalingManager = V2TimSignalingManager();

  /// 获取消息管理器
  V2TimMessageManager getMessageManager() => _messageManager;

  /// 获取群组管理器
  V2TimGroupManager getGroupManager() => _groupManager;

  /// 获取会话管理器
  V2TimConversationManager getConversationManager() => _conversationManager;

  /// 获取好友关系链管理器
  V2TimFriendshipManager getFriendshipManager() => _friendshipManager;

  /// 获取离线推送管理器
  V2TimOfflinePushManager getOfflinePushManager() => _offlinePushManager;

  /// 获取信令管理器
  V2TimSignalingManager getSignalingManager() => _signalingManager;

  // ============ 初始化与登录 ============

  /// 初始化 SDK
  Future<V2TimValueCallback<bool>> initSDK({
    required int sdkAppID,
    V2TimLogLevel? logLevel,
    V2TimSDKListener? listener,
  }) async {
    try {
      // 初始化 OpenIM - 硬编码服务器配置（用户决定）
      await OpenIM.iMManager.initSDK(
        platformID: 2, // Flutter platform
        apiAddr: 'http://43.155.69.205:10002', // 硬编码 API 地址
        wsAddr: 'ws://43.155.69.205:10001', // 硬编码 WebSocket 地址
        dataDir: './openim_data', // 硬编码数据目录
        logLevel: _convertLogLevel(logLevel),
        listener: OnConnectListener(),
      );

      // 添加监听器
      if (listener != null) {
        V2TimListenerManager().addSDKListener(listener);
      }

      // 初始化监听器桥接
      V2TimListenerBridge().initialize();

      return V2TimValueCallback.success(true);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 反初始化 SDK
  Future<V2TimCallback> unInitSDK() async {
    try {
      OpenIM.iMManager.unInitSDK();
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 登录
  Future<V2TimCallback> login({
    required String userID,
    required String userSig,
  }) async {
    try {
      await OpenIM.iMManager.login(
        userID: userID,
        token: userSig,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 登出
  Future<V2TimCallback> logout() async {
    try {
      await OpenIM.iMManager.logout();
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 获取登录用户
  Future<String?> getLoginUser() async {
    return OpenIM.iMManager.userID;
  }

  /// 获取登录状态
  Future<V2TimValueCallback<int>> getLoginStatus() async {
    try {
      final status = await OpenIMApiWrapper.getLoginStatus();
      return V2TimValueCallback.success(status);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 获取服务器时间
  Future<int> getServerTime() async {
    // OpenIM 不直接提供服务器时间，返回本地时间
    return DateTime.now().millisecondsSinceEpoch ~/ 1000;
  }

  /// 获取版本号
  String getVersion() {
    return "1.0.0"; // TODO: 从配置获取
  }

  // ============ 用户管理 ============

  /// 设置自己的资料
  Future<V2TimCallback> setSelfInfo({
    String? nickName,
    String? faceUrl,
    String? selfSignature,
    int? gender,
    int? allowType,
    int? birthday,
    int? level,
    int? role,
    Map<String, String>? customInfo,
  }) async {
    try {
      // 构建扩展字段 JSON，存储 Tencent 特有字段
      Map<String, dynamic> exData = {};

      // 存储 Tencent SDK 特有字段到 ex 字段
      if (gender != null) exData['gender'] = gender;
      if (birthday != null) exData['birthday'] = birthday;
      if (level != null) exData['level'] = level;
      if (role != null) exData['role'] = role;
      if (selfSignature != null) exData['selfSignature'] = selfSignature;
      if (allowType != null) exData['allowType'] = allowType;
      if (customInfo != null) exData['customInfo'] = customInfo;

      // 调用 OpenIM 设置用户信息
      await OpenIMApiWrapper.setSelfInfo(
        nickname: nickName,
        faceURL: faceUrl,
        gender: gender, // OpenIM 也支持 gender
        birth: birthday, // OpenIM 支持 birth
        ex: exData.isNotEmpty ? jsonEncode(exData) : null,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 获取用户资料
  Future<V2TimValueCallback<List<V2TimUserFullInfo>>> getUsersInfo({
    required List<String> userIDList,
  }) async {
    try {
      final publicUsers = await OpenIM.iMManager.userManager.getUsersInfo(
        userIDList: userIDList,
      );
      // 将 PublicUserInfo 转换为 UserInfo，并解析扩展字段
      final users = publicUsers.map((p) {
        final userInfo = UserInfo(
          userID: p.userID,
          nickname: p.nickname,
          faceURL: p.faceURL,
          // gender 需要从 ex 字段读取或存储
          ex: p.ex,
        );

        // 解析 ex 字段中的扩展数据
        if (p.ex != null && p.ex!.isNotEmpty) {
          try {
            final exData = jsonDecode(p.ex!) as Map<String, dynamic>;
            // 这些扩展属性会通过 V2TimUserFullInfoExtension 访问
            // 在 v2_tim_models.dart 中定义的扩展会处理这些
          } catch (e) {
            // 忽略 JSON 解析错误
          }
        }

        return userInfo;
      }).toList();
      return V2TimValueCallback.success(users);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 设置用户状态
  Future<V2TimCallback> setSelfStatus({
    required V2TimUserStatus status,
  }) async {
    try {
      // OpenIM 不支持 setSelfStatus，暂时返回成功
      // TODO: 可以考虑将状态存储在 ex 字段中
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 获取用户状态
  Future<V2TimValueCallback<List<V2TimUserStatus>>> getUserStatus({
    required List<String> userIDList,
  }) async {
    try {
      final statusList = await OpenIM.iMManager.userManager.getUserStatus(
        userIDList,
      );
      final v2StatusList = statusList
          .map((s) => V2TimUserStatus(
                userID: s.userID,
                statusType: s.status,
                customStatus: null, // OpenIM 的 UserStatusInfo 没有 ex 字段
              ))
          .toList();
      return V2TimValueCallback.success(v2StatusList);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 订阅用户状态
  Future<V2TimCallback> subscribeUserStatus({
    required List<String> userIDList,
  }) async {
    try {
      await OpenIM.iMManager.userManager.subscribeUsersStatus(
        userIDList,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 取消订阅用户状态
  Future<V2TimCallback> unsubscribeUserStatus({
    required List<String> userIDList,
  }) async {
    try {
      await OpenIM.iMManager.userManager.unsubscribeUsersStatus(
        userIDList,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  // ============ 简单消息收发接口 ============

  /// 发送 C2C 文本消息
  Future<V2TimValueCallback<V2TimMessage>> sendC2CTextMessage({
    required String text,
    required String userID,
  }) async {
    try {
      final message = await OpenIM.iMManager.messageManager.createTextMessage(
        text: text,
      );
      final result = await OpenIM.iMManager.messageManager.sendMessage(
        message: message,
        userID: userID,
        offlinePushInfo: OfflinePushInfo(),
      );
      return V2TimValueCallback.success(result);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 发送 C2C 自定义消息
  Future<V2TimValueCallback<V2TimMessage>> sendC2CCustomMessage({
    required String customData,
    required String userID,
  }) async {
    try {
      final message = await OpenIM.iMManager.messageManager.createCustomMessage(
        data: customData,
        extension: '',
        description: '',
      );
      final result = await OpenIM.iMManager.messageManager.sendMessage(
        message: message,
        userID: userID,
        offlinePushInfo: OfflinePushInfo(),
      );
      return V2TimValueCallback.success(result);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 发送群组文本消息
  Future<V2TimValueCallback<V2TimMessage>> sendGroupTextMessage({
    required String text,
    required String groupID,
    int priority = 0,
  }) async {
    try {
      final message = await OpenIM.iMManager.messageManager.createTextMessage(
        text: text,
      );
      final result = await OpenIM.iMManager.messageManager.sendMessage(
        message: message,
        groupID: groupID,
        offlinePushInfo: OfflinePushInfo(),
      );
      return V2TimValueCallback.success(result);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 发送群组自定义消息
  Future<V2TimValueCallback<V2TimMessage>> sendGroupCustomMessage({
    required String customData,
    required String groupID,
    int priority = 0,
  }) async {
    try {
      final message = await OpenIM.iMManager.messageManager.createCustomMessage(
        data: customData,
        extension: '',
        description: '',
      );
      final result = await OpenIM.iMManager.messageManager.sendMessage(
        message: message,
        groupID: groupID,
        offlinePushInfo: OfflinePushInfo(),
      );
      return V2TimValueCallback.success(result);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  // ============ 监听器管理 ============

  /// 添加 SDK 监听器
  void addSDKListener(V2TimSDKListener listener) {
    V2TimListenerManager().addSDKListener(listener);
  }

  /// 移除 SDK 监听器
  void removeSDKListener(V2TimSDKListener listener) {
    V2TimListenerManager().removeSDKListener(listener);
  }

  /// 添加简单消息监听器
  void addSimpleMsgListener(V2TimSimpleMsgListener listener) {
    V2TimListenerManager().addSimpleMsgListener(listener);
  }

  /// 移除简单消息监听器
  void removeSimpleMsgListener(V2TimSimpleMsgListener listener) {
    V2TimListenerManager().removeSimpleMsgListener(listener);
  }

  /// 设置 APNs 监听器
  void setAPNSListener() {
    // TODO: 实现 APNs 监听
  }

  /// 设置 Android 离线推送配置
  Future<V2TimCallback> setAndroidOfflinePushConfig({
    required int businessID,
    required String token,
    required bool isTPNSToken,
  }) async {
    // TODO: 实现 Android 离线推送配置
    return V2TimCallback.success();
  }

  /// 设置离线推送配置
  Future<V2TimCallback> setOfflinePushConfig({
    required String token,
    required int businessID,
    required bool isTPNSToken,
  }) async {
    // TODO: 实现离线推送配置
    return V2TimCallback.success();
  }

  /// 设置好友验证类型
  Future<V2TimCallback> setFriendListener({
    V2TimFriendshipListener? listener,
  }) async {
    if (listener != null) {
      V2TimListenerManager().addFriendshipListener(listener);
    }
    return V2TimCallback.success();
  }

  /// 设置群组监听器
  void setGroupListener({
    V2TimGroupListener? listener,
  }) {
    if (listener != null) {
      V2TimListenerManager().addGroupListener(listener);
    }
  }

  /// 设置会话监听器
  void setConversationListener({
    V2TimConversationListener? listener,
  }) {
    if (listener != null) {
      V2TimListenerManager().addConversationListener(listener);
    }
  }

  // ============ 工具方法 ============

  /// 转换日志级别
  int _convertLogLevel(V2TimLogLevel? level) {
    switch (level) {
      case V2TimLogLevel.V2TIM_LOG_NONE:
        return 6;
      case V2TimLogLevel.V2TIM_LOG_DEBUG:
        return 5;
      case V2TimLogLevel.V2TIM_LOG_INFO:
        return 4;
      case V2TimLogLevel.V2TIM_LOG_WARN:
        return 3;
      case V2TimLogLevel.V2TIM_LOG_ERROR:
        return 2;
      default:
        return 4;
    }
  }

  // ============ 群组相关接口 ============

  /// 加入群组
  /// [joinSource] 2: Invited, 3: Searched, 4: Using a QR code
  Future<V2TimCallback> joinGroup({
    required String groupID,
    required String message,
    int joinSource = 2,
  }) async {
    try {
      await OpenIM.iMManager.groupManager.joinGroup(
        groupID: groupID,
        reason: message,
        joinSource: joinSource,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 退出群组
  Future<V2TimCallback> quitGroup({
    required String groupID,
  }) async {
    try {
      await OpenIM.iMManager.groupManager.quitGroup(
        groupID: groupID,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 解散群组
  Future<V2TimCallback> dismissGroup({
    required String groupID,
  }) async {
    try {
      await OpenIM.iMManager.groupManager.dismissGroup(
        groupID: groupID,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 添加群组监听器
  void addGroupListener(V2TimGroupListener listener) {
    V2TimListenerManager().addGroupListener(listener);
  }

  /// 移除群组监听器
  void removeGroupListener(V2TimGroupListener listener) {
    V2TimListenerManager().removeGroupListener(listener);
  }

  // ============ UIKit 监听器管理 ============

  // 用于存储UIKit监听器的Map
  final Map<String, V2TimUIKitListener> _uikitListeners = {};

  /// 添加 UIKit 监听器
  String addUIKitListener({
    required V2TimUIKitListener listener,
  }) {
    // 生成唯一ID
    final String uuid = DateTime.now().millisecondsSinceEpoch.toString() +
        '_' +
        (listener.hashCode.toString());
    _uikitListeners[uuid] = listener;
    return uuid;
  }

  /// 移除 UIKit 监听器
  void removeUIKitListener({
    required String uuid,
  }) {
    _uikitListeners.remove(uuid);
  }

  /// 触发 UIKit 事件
  void emitUIKitEvent(Map<String, dynamic> event) {
    for (var listener in _uikitListeners.values) {
      listener.onUiKitEventEmit?.call(event);
    }
  }
}

/// V2Tim 日志级别
enum V2TimLogLevel {
  V2TIM_LOG_NONE,
  V2TIM_LOG_DEBUG,
  V2TIM_LOG_INFO,
  V2TIM_LOG_WARN,
  V2TIM_LOG_ERROR,
}

/// 登录状态
class V2TimLoginStatus {
  static const int V2TIM_STATUS_LOGINED = 1;
  static const int V2TIM_STATUS_LOGINING = 2;
  static const int V2TIM_STATUS_LOGOUT = 3;
}
