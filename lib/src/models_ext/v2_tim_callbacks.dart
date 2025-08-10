/// V2Tim 回调系统 - 让 Tencent Cloud Chat 组件可以使用 OpenIM SDK
///
/// 这个文件提供了 Tencent Cloud Chat SDK 回调到 OpenIM SDK 的映射
/// 通过回调适配，实现异步API兼容

import 'dart:async';
import '../models/message.dart';
import '../models/group_info.dart';
import '../models/user_info.dart';
import '../models/conversation_info.dart';
import '../../flutter_openim_sdk.dart';
import 'v2_tim_models.dart';

// ============ 基础回调类型 ============

/// V2TimCallback - 基础回调（无返回值）
class V2TimCallback {
  final int code;
  final String desc;

  V2TimCallback({
    this.code = 0,
    this.desc = '',
  });

  /// 成功回调
  static V2TimCallback success() => V2TimCallback(code: 0, desc: 'success');

  /// 失败回调
  static V2TimCallback fail(int code, String desc) =>
      V2TimCallback(code: code, desc: desc);

  /// 是否成功
  bool get isSuccess => code == 0;
}

/// V2TimValueCallback<T> - 带返回值的回调
class V2TimValueCallback<T> {
  final int code;
  final String desc;
  final T? data;

  V2TimValueCallback({
    this.code = 0,
    this.desc = '',
    this.data,
  });

  /// 成功回调
  static V2TimValueCallback<T> success<T>(T data) =>
      V2TimValueCallback<T>(code: 0, desc: 'success', data: data);

  /// 失败回调
  static V2TimValueCallback<T> fail<T>(int code, String desc) =>
      V2TimValueCallback<T>(code: code, desc: desc, data: null);

  /// 是否成功
  bool get isSuccess => code == 0;
}

// ============ 监听器基类 ============

/// V2TimSDKListener - SDK 监听器
abstract class V2TimSDKListener {
  /// 连接成功
  void onConnecting() {}

  /// 连接成功
  void onConnectSuccess() {}

  /// 连接失败
  void onConnectFailed(int code, String error) {}

  /// 被踢下线
  void onKickedOffline() {}

  /// 用户登录票据过期
  void onUserSigExpired() {}

  /// 当前用户资料发生更新
  void onSelfInfoUpdated(V2TimUserFullInfo info) {}

  /// 用户状态变更
  void onUserStatusChanged(List<V2TimUserStatus> statusList) {}
}

/// V2TimSimpleMsgListener - 简单消息监听器
abstract class V2TimSimpleMsgListener {
  /// 收到 C2C 文本消息
  void onRecvC2CTextMessage({
    required String msgID,
    required V2TimUserInfo sender,
    required String text,
  }) {}

  /// 收到 C2C 自定义（信令）消息
  void onRecvC2CCustomMessage({
    required String msgID,
    required V2TimUserInfo sender,
    required String customData,
  }) {}

  /// 收到群文本消息
  void onRecvGroupTextMessage({
    required String msgID,
    required String groupID,
    required V2TimGroupMemberInfo sender,
    required String text,
  }) {}

  /// 收到群自定义（信令）消息
  void onRecvGroupCustomMessage({
    required String msgID,
    required String groupID,
    required V2TimGroupMemberInfo sender,
    required String customData,
  }) {}
}

/// V2TimAdvancedMsgListener - 高级消息监听器
abstract class V2TimAdvancedMsgListener {
  /// 收到新消息
  void onRecvNewMessage(V2TimMessage msg) {}

  /// 消息已读回执
  void onRecvMessageReadReceipts(List<V2TimMessageReceipt> receiptList) {}

  /// 消息撤回
  void onRecvMessageRevoked(String msgID) {}

  /// 消息内容被修改
  void onRecvMessageModified(V2TimMessage msg) {}

  /// 消息扩展信息更新
  void onRecvMessageExtensionsChanged(String msgID, List extensions) {}

  /// 消息扩展信息删除
  void onRecvMessageExtensionsDeleted(String msgID, List extensionKeys) {}

  /// 消息下载进度回调
  void onMessageDownloadProgressCallback(
      V2TimMessageDownloadProgress progress) {}
}

/// V2TimGroupListener - 群组监听器
abstract class V2TimGroupListener {
  /// 有新成员加入群
  void onMemberEnter(String groupID, List<V2TimGroupMemberInfo> memberList) {}

  /// 有成员离开群
  void onMemberLeave(String groupID, V2TimGroupMemberInfo member) {}

  /// 群成员被邀请
  void onMemberInvited(String groupID, V2TimGroupMemberInfo opUser,
      List<V2TimGroupMemberInfo> memberList) {}

  /// 群成员被踢出
  void onMemberKicked(String groupID, V2TimGroupMemberInfo opUser,
      List<V2TimGroupMemberInfo> memberList) {}

  /// 群成员信息被修改
  void onMemberInfoChanged(String groupID,
      List<V2TimGroupMemberChangeInfo> v2TIMGroupMemberChangeInfoList) {}

  /// 创建群组
  void onGroupCreated(String groupID) {}

  /// 群组被解散
  void onGroupDismissed(String groupID, V2TimGroupMemberInfo opUser) {}

  /// 群组资料被修改
  void onGroupInfoChanged(
      String groupID, List<V2TimGroupChangeInfo> changeInfos) {}

  /// 收到加群申请
  void onReceiveJoinApplication(
      String groupID, V2TimGroupMemberInfo member, String opReason) {}

  /// 加群申请被处理
  void onApplicationProcessed(String groupID, V2TimGroupMemberInfo opUser,
      bool isAgreeJoin, String opReason) {}

  /// 群属性更新
  void onGroupAttributeChanged(
      String groupID, Map<String, String> groupAttributeMap) {}

  /// 话题创建
  void onTopicCreated(String groupID, String topicID) {}

  /// 话题删除
  void onTopicDeleted(String groupID, List<String> topicIDList) {}

  /// 话题信息更新
  void onTopicInfoChanged(String groupID, V2TimTopicInfo topicInfo) {}
}

/// V2TimConversationListener - 会话监听器
abstract class V2TimConversationListener {
  /// 同步服务器会话开始
  void onSyncServerStart() {}

  /// 同步服务器会话完成
  void onSyncServerFinish() {}

  /// 同步服务器会话失败
  void onSyncServerFailed() {}

  /// 有会话新增
  void onNewConversation(List<V2TimConversation> conversationList) {}

  /// 有会话更新
  void onConversationChanged(List<V2TimConversation> conversationList) {}

  /// 有会话被删除
  void onConversationDeleted(List<String> conversationIDList) {}

  /// 会话未读总数变更
  void onTotalUnreadMessageCountChanged(int totalUnreadCount) {}

  /// 会话分组被创建
  void onConversationGroupCreated(
      String groupName, List<V2TimConversation> conversationList) {}

  /// 会话分组被删除
  void onConversationGroupDeleted(String groupName) {}

  /// 会话分组名变更
  void onConversationGroupNameChanged(String oldName, String newName) {}

  /// 会话分组新增会话
  void onConversationsAddedToGroup(
      String groupName, List<V2TimConversation> conversationList) {}

  /// 会话分组删除会话
  void onConversationsDeletedFromGroup(
      String groupName, List<String> conversationIDList) {}
}

/// V2TimFriendshipListener - 好友关系链监听器
abstract class V2TimFriendshipListener {
  /// 好友申请新增
  void onFriendApplicationListAdded(
      List<V2TimFriendApplication> applicationList) {}

  /// 好友申请删除
  void onFriendApplicationListDeleted(List<String> userIDList) {}

  /// 好友申请已读
  void onFriendApplicationListRead() {}

  /// 好友新增
  void onFriendListAdded(List<V2TimFriendInfo> users) {}

  /// 好友删除
  void onFriendListDeleted(List<String> userList) {}

  /// 黑名单新增
  void onBlackListAdd(List<V2TimFriendInfo> infoList) {}

  /// 黑名单删除
  void onBlackListDeleted(List<String> userList) {}

  /// 好友资料更新
  void onFriendInfoChanged(List<V2TimFriendInfo> infoList) {}
}

// ============ 监听器管理器 ============

/// V2TimListenerManager - 管理所有监听器
class V2TimListenerManager {
  static final V2TimListenerManager _instance =
      V2TimListenerManager._internal();
  factory V2TimListenerManager() => _instance;
  V2TimListenerManager._internal();

  // 监听器列表
  final List<V2TimSDKListener> _sdkListeners = [];
  final List<V2TimSimpleMsgListener> _simpleMsgListeners = [];
  final List<V2TimAdvancedMsgListener> _advancedMsgListeners = [];
  final List<V2TimGroupListener> _groupListeners = [];
  final List<V2TimConversationListener> _conversationListeners = [];
  final List<V2TimFriendshipListener> _friendshipListeners = [];

  // 添加监听器
  void addSDKListener(V2TimSDKListener listener) => _sdkListeners.add(listener);
  void addSimpleMsgListener(V2TimSimpleMsgListener listener) =>
      _simpleMsgListeners.add(listener);
  void addAdvancedMsgListener(V2TimAdvancedMsgListener listener) =>
      _advancedMsgListeners.add(listener);
  void addGroupListener(V2TimGroupListener listener) =>
      _groupListeners.add(listener);
  void addConversationListener(V2TimConversationListener listener) =>
      _conversationListeners.add(listener);
  void addFriendshipListener(V2TimFriendshipListener listener) =>
      _friendshipListeners.add(listener);

  // 移除监听器
  void removeSDKListener(V2TimSDKListener listener) =>
      _sdkListeners.remove(listener);
  void removeSimpleMsgListener(V2TimSimpleMsgListener listener) =>
      _simpleMsgListeners.remove(listener);
  void removeAdvancedMsgListener(V2TimAdvancedMsgListener listener) =>
      _advancedMsgListeners.remove(listener);
  void removeGroupListener(V2TimGroupListener listener) =>
      _groupListeners.remove(listener);
  void removeConversationListener(V2TimConversationListener listener) =>
      _conversationListeners.remove(listener);
  void removeFriendshipListener(V2TimFriendshipListener listener) =>
      _friendshipListeners.remove(listener);

  // 触发事件
  void notifySDKListeners(Function(V2TimSDKListener) callback) {
    for (var listener in _sdkListeners) {
      callback(listener);
    }
  }

  void notifySimpleMsgListeners(Function(V2TimSimpleMsgListener) callback) {
    for (var listener in _simpleMsgListeners) {
      callback(listener);
    }
  }

  void notifyAdvancedMsgListeners(Function(V2TimAdvancedMsgListener) callback) {
    for (var listener in _advancedMsgListeners) {
      callback(listener);
    }
  }

  void notifyGroupListeners(Function(V2TimGroupListener) callback) {
    for (var listener in _groupListeners) {
      callback(listener);
    }
  }

  void notifyConversationListeners(
      Function(V2TimConversationListener) callback) {
    for (var listener in _conversationListeners) {
      callback(listener);
    }
  }

  void notifyFriendshipListeners(Function(V2TimFriendshipListener) callback) {
    for (var listener in _friendshipListeners) {
      callback(listener);
    }
  }
}

// ============ 辅助类 ============

/// V2TimTopicInfo - 话题信息（OpenIM暂不支持）
class V2TimTopicInfo {
  String? topicID;
  String? topicName;
  String? topicFaceUrl;
  String? introduction;
  String? notification;
  bool? isAllMute;
  int? selfMuteTime;
  String? customString;
  int? recvOpt;
  String? draftText;
  int? unreadCount;
  V2TimMessage? lastMessage;
  List<V2TimGroupAtInfo>? groupAtInfoList;

  V2TimTopicInfo({
    this.topicID,
    this.topicName,
    this.topicFaceUrl,
    this.introduction,
    this.notification,
    this.isAllMute,
    this.selfMuteTime,
    this.customString,
    this.recvOpt,
    this.draftText,
    this.unreadCount,
    this.lastMessage,
    this.groupAtInfoList,
  });
}

/// V2TimGroupAtInfo - 群@信息
class V2TimGroupAtInfo {
  int? seq;
  String? atType;

  V2TimGroupAtInfo({
    this.seq,
    this.atType,
  });
}

/// V2TimPermissionGroupInfo - 权限组信息
class V2TimPermissionGroupInfo {
  String? groupID;
  String? groupName;
  String? customData;
  int? memberCount;

  V2TimPermissionGroupInfo({
    this.groupID,
    this.groupName,
    this.customData,
    this.memberCount,
  });
}

/// V2TimTopicPermissionResult - 话题权限结果
class V2TimTopicPermissionResult {
  int? resultCode;
  String? resultMessage;
  String? topicID;
  List<V2TimPermissionGroupInfo>? permissionGroupInfoList;

  V2TimTopicPermissionResult({
    this.resultCode,
    this.resultMessage,
    this.topicID,
    this.permissionGroupInfoList,
  });
}

// ============ UIKit 监听器 ============

/// V2TimUIKitListener - UIKit 特殊事件监听器
class V2TimUIKitListener {
  final Function(Map<String, dynamic>)? onUiKitEventEmit;
  
  V2TimUIKitListener({
    this.onUiKitEventEmit,
  });
}

// ============ 回调转换工具 ============

/// 将 OpenIM Future 转换为 V2Tim 回调
class V2TimCallbackConverter {
  /// 转换无返回值的 Future
  static Future<V2TimCallback> fromFuture(Future<dynamic> future) async {
    try {
      await future;
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 转换带返回值的 Future
  static Future<V2TimValueCallback<T>> fromValueFuture<T>(
      Future<T> future) async {
    try {
      final result = await future;
      return V2TimValueCallback.success(result);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 同步执行并返回回调
  static V2TimCallback execute(Function() action) {
    try {
      action();
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 同步执行并返回带值回调
  static V2TimValueCallback<T> executeWithValue<T>(T Function() action) {
    try {
      final result = action();
      return V2TimValueCallback.success(result);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
}

// ============ OpenIM 监听器桥接 ============

/// 将 OpenIM 监听器桥接到 V2Tim 监听器
class V2TimListenerBridge {
  static final V2TimListenerBridge _instance = V2TimListenerBridge._internal();
  factory V2TimListenerBridge() => _instance;
  V2TimListenerBridge._internal();

  /// 初始化监听器桥接
  void initialize() {
    OnConnectListener(
      onConnecting: () {
        V2TimListenerManager().notifySDKListeners((l) => l.onConnecting());
      },
      onConnectSuccess: () {
        V2TimListenerManager().notifySDKListeners((l) => l.onConnectSuccess());
      },
      onConnectFailed: (code, msg) {
        V2TimListenerManager().notifySDKListeners(
            (l) => l.onConnectFailed(code ?? -1, msg ?? ''));
      },
      onKickedOffline: () {
        V2TimListenerManager().notifySDKListeners((l) => l.onKickedOffline());
      },
      onUserTokenExpired: () {
        V2TimListenerManager().notifySDKListeners((l) => l.onUserSigExpired());
      },
    );
    // 消息监听器
    OpenIM.iMManager.messageManager.setAdvancedMsgListener(
      OnAdvancedMsgListener(
        onRecvNewMessage: (msg) {
          V2TimListenerManager()
              .notifyAdvancedMsgListeners((l) => l.onRecvNewMessage(msg));
        },
        onNewRecvMessageRevoked: (info) {
          V2TimListenerManager().notifyAdvancedMsgListeners(
              (l) => l.onRecvMessageRevoked(info.clientMsgID ?? ''));
        },
        onRecvC2CReadReceipt: (list) {
          final receiptList = list
              .map((r) => V2TimMessageReceipt(
                    msgID: r.msgIDList?.firstOrNull,
                    userID: r.userID,
                    isPeerRead: true,
                    timestamp: r.readTime,
                  ))
              .toList();
          V2TimListenerManager().notifyAdvancedMsgListeners(
              (l) => l.onRecvMessageReadReceipts(receiptList));
        },
        // OpenIM 不支持 onRecvGroupMessageReadReceipt
        // TODO: 后续版本如果支持可以添加
      ),
    );

    // 群组监听器
    OpenIM.iMManager.groupManager.setGroupListener(
      OnGroupListener(
        onGroupInfoChanged: (info) {
          V2TimListenerManager().notifyGroupListeners(
              (l) => l.onGroupInfoChanged(info.groupID ?? '', []));
        },
        onGroupMemberAdded: (info) {
          // GroupMembersInfo 是单个成员信息，不是列表
          final member = V2TimGroupMemberInfo(
            userID: info.userID,
            nickName: info.nickname,
            faceURL: info.faceURL,
          );
          V2TimListenerManager().notifyGroupListeners(
              (l) => l.onMemberEnter(info.groupID ?? '', [member]));
        },
        onGroupMemberDeleted: (info) {
          // GroupMembersInfo 是单个成员信息，不是列表
          final member = V2TimGroupMemberInfo(
            userID: info.userID,
            nickName: info.nickname,
            faceURL: info.faceURL,
          );
          V2TimListenerManager().notifyGroupListeners(
              (l) => l.onMemberLeave(info.groupID ?? '', member));
        },
        onGroupApplicationAccepted: (info) {
          V2TimListenerManager().notifyGroupListeners((l) =>
              l.onApplicationProcessed(info.groupID ?? '',
                  V2TimGroupMemberInfo(), true, info.reqMsg ?? ''));
        },
        onGroupApplicationRejected: (info) {
          V2TimListenerManager().notifyGroupListeners((l) =>
              l.onApplicationProcessed(info.groupID ?? '',
                  V2TimGroupMemberInfo(), false, info.reqMsg ?? ''));
        },
        onGroupDismissed: (info) {
          V2TimListenerManager().notifyGroupListeners((l) =>
              l.onGroupDismissed(info.groupID ?? '', V2TimGroupMemberInfo()));
        },
      ),
    );

    // 会话监听器
    OpenIM.iMManager.conversationManager.setConversationListener(
      OnConversationListener(
        onSyncServerStart: (reopenProgress) {
          V2TimListenerManager()
              .notifyConversationListeners((l) => l.onSyncServerStart());
        },
        onSyncServerFinish: (reopenProgress) {
          V2TimListenerManager()
              .notifyConversationListeners((l) => l.onSyncServerFinish());
        },
        onSyncServerFailed: (reopenProgress) {
          V2TimListenerManager()
              .notifyConversationListeners((l) => l.onSyncServerFailed());
        },
        onNewConversation: (list) {
          V2TimListenerManager()
              .notifyConversationListeners((l) => l.onNewConversation(list));
        },
        onConversationChanged: (list) {
          V2TimListenerManager().notifyConversationListeners(
              (l) => l.onConversationChanged(list));
        },
        onTotalUnreadMessageCountChanged: (count) {
          V2TimListenerManager().notifyConversationListeners(
              (l) => l.onTotalUnreadMessageCountChanged(count));
        },
      ),
    );

    // 好友监听器
    OpenIM.iMManager.friendshipManager.setFriendshipListener(
      OnFriendshipListener(
        onFriendApplicationAdded: (info) {
          final applicationList = [info]
              .map((a) => V2TimFriendApplication(
                    fromUserID: a.fromUserID,
                    reqMsg: a.reqMsg,
                    createTime: a.createTime,
                  ))
              .toList();
          V2TimListenerManager().notifyFriendshipListeners(
              (l) => l.onFriendApplicationListAdded(applicationList));
        },
        onFriendApplicationDeleted: (info) {
          V2TimListenerManager().notifyFriendshipListeners(
              (l) => l.onFriendApplicationListDeleted([info.fromUserID ?? '']));
        },
        onFriendAdded: (info) {
          V2TimListenerManager()
              .notifyFriendshipListeners((l) => l.onFriendListAdded([info]));
        },
        onFriendDeleted: (info) {
          V2TimListenerManager().notifyFriendshipListeners(
              (l) => l.onFriendListDeleted([info.userID ?? '']));
        },
        onFriendInfoChanged: (info) {
          V2TimListenerManager()
              .notifyFriendshipListeners((l) => l.onFriendInfoChanged([info]));
        },
        onBlackAdded: (info) {
          // BlacklistInfo 转换为 FriendInfo
          final friendInfo = FriendInfo(
            userID: info.userID,
            nickname: info.nickname,
            faceURL: info.faceURL,
          );
          V2TimListenerManager()
              .notifyFriendshipListeners((l) => l.onBlackListAdd([friendInfo]));
        },
        onBlackDeleted: (info) {
          V2TimListenerManager().notifyFriendshipListeners(
              (l) => l.onBlackListDeleted([info.userID ?? '']));
        },
      ),
    );
  }
}
