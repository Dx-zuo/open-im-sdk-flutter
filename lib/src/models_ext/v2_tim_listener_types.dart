/// V2Tim 监听器类型定义 - 提供消息监听器回调类型

import '../models_ext/v2_tim_models.dart';

// ============ 消息相关回调类型 ============

/// 收到C2C已读回执回调
typedef OnRecvC2CReadReceiptCallback = void Function(List<V2TimMessageReceipt> receiptList);

/// 收到消息撤回回调
typedef OnRecvMessageRevokedCallback = void Function(String msgID);

/// 收到新消息回调
typedef OnRecvNewMessageCallback = void Function(V2TimMessage msg);

/// 发送消息进度回调
typedef OnSendMessageProgressCallback = void Function(V2TimMessage msg, int progress);

/// 收到消息修改回调
typedef OnRecvMessageModified = void Function(V2TimMessage msg);

/// 收到消息已读回执回调
typedef OnRecvMessageReadReceipts = void Function(List<V2TimMessageReceipt> receiptList);

/// 收到消息扩展变更回调
typedef OnRecvMessageExtensionsChanged = void Function(String msgID, List<V2TimMessageExtension> extensions);

/// 收到消息扩展删除回调
typedef OnRecvMessageExtensionsDeleted = void Function(String msgID, List<String> extensionKeys);

/// 收到消息表情回复变更回调
typedef OnRecvMessageReactionsChanged = void Function(List<V2TimMessageReactionChangeInfo> changeList);

/// 消息下载进度回调
typedef OnMessageDownloadProgressCallback = void Function(V2TimMessageDownloadProgress progress);

/// 收到消息撤回回调（带信息）
typedef OnRecvMessageRevoked = void Function(String msgID, V2TimUserFullInfo revokerInfo);

// ============ 辅助类型 ============

/// 消息回执
class V2TimMessageReceipt {
  String? msgID;
  String? userID;
  bool? isPeerRead;
  int? timestamp;
  int? readCount;
  int? unreadCount;
  
  V2TimMessageReceipt({
    this.msgID,
    this.userID,
    this.isPeerRead,
    this.timestamp,
    this.readCount,
    this.unreadCount,
  });
}

/// 消息扩展
class V2TimMessageExtension {
  String? extensionKey;
  String? extensionValue;
  
  V2TimMessageExtension({
    this.extensionKey,
    this.extensionValue,
  });
}

/// 消息表情回复变更信息
class V2TimMessageReactionChangeInfo {
  String? msgID;
  List<V2TimMessageReaction>? reactionList;
  
  V2TimMessageReactionChangeInfo({
    this.msgID,
    this.reactionList,
  });
}

/// 消息表情回复
class V2TimMessageReaction {
  String? reactionID;
  int? totalUserCount;
  List<V2TimUserInfo>? partialUserList;
  bool? reactedByMyself;
  
  V2TimMessageReaction({
    this.reactionID,
    this.totalUserCount,
    this.partialUserList,
    this.reactedByMyself,
  });
}

/// 消息下载进度
class V2TimMessageDownloadProgress {
  bool? isFinish;
  bool? isError;
  int? currentSize;
  int? totalSize;
  int? type;
  bool? isSnapshot;
  String? path;
  String? errorCode;
  String? errorDesc;
  
  V2TimMessageDownloadProgress({
    this.isFinish,
    this.isError,
    this.currentSize,
    this.totalSize,
    this.type,
    this.isSnapshot,
    this.path,
    this.errorCode,
    this.errorDesc,
  });
}

/// GroupMemberRoleTypeEnum - 群成员角色类型枚举
class GroupMemberRoleTypeEnum {
  static const int V2TIM_GROUP_MEMBER_ROLE_MEMBER = 200;
  static const int V2TIM_GROUP_MEMBER_ROLE_ADMIN = 300;
  static const int V2TIM_GROUP_MEMBER_ROLE_OWNER = 400;
}