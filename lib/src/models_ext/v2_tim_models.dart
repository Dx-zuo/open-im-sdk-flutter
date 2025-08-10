/// V2Tim 兼容模型 - 让 Tencent Cloud Chat 组件可以使用 OpenIM SDK
///
/// 这个文件提供了 Tencent Cloud Chat SDK 模型到 OpenIM SDK 的映射
/// 通过类型别名和扩展，实现API兼容

import 'dart:convert';
import 'package:flutter_openim_sdk/src/enum/group_status.dart';

import '../models/message.dart';
import '../models/group_info.dart';
import '../models/user_info.dart';
import '../models/conversation_info.dart';
import '../../flutter_openim_sdk.dart';

// ============ 类型别名映射 ============
// 直接将 V2Tim 类型映射到 OpenIM 类型

/// V2TimMessage 映射到 Message
typedef V2TimMessage = Message;

/// V2TimGroupInfo 映射到 GroupInfo
typedef V2TimGroupInfo = GroupInfo;

/// V2TimGroupMemberFullInfo 映射到 GroupMembersInfo
typedef V2TimGroupMemberFullInfo = GroupMembersInfo;

/// V2TimUserFullInfo 映射到 UserInfo
typedef V2TimUserInfo = UserInfo;
typedef V2TimUserFullInfo = UserInfo;

/// V2TimConversation 映射到 ConversationInfo
typedef V2TimConversation = ConversationInfo;

/// V2TimFriendInfo 映射到 FriendInfo
typedef V2TimFriendInfo = FriendInfo;

/// V2TimGroupApplication 映射到 GroupApplicationInfo
typedef V2TimGroupApplication = GroupApplicationInfo;

/// GroupApplicationInfo 扩展 - 添加 V2TimGroupApplication 兼容属性
extension V2TimGroupApplicationExtension on GroupApplicationInfo {
  /// V2TimGroupApplication 的 fromUser
  String? get fromUser => userID;

  /// V2TimGroupApplication 的 fromUserNickname
  String? get fromUserNickname => nickname;

  /// V2TimGroupApplication 的 fromUserFaceUrl
  String? get fromUserFaceUrl => userFaceURL;

  /// V2TimGroupApplication 的 toUser (目标用户，通常是处理人)
  String? get toUser => inviterUserID;

  /// V2TimGroupApplication 的 addTime (申请时间)
  int? get addTime => createTime;

  /// V2TimGroupApplication 的 type (申请类型)
  int get type => joinSource ?? 2;
}

/// V2TimFriendApplication 映射到 FriendApplicationInfo
typedef V2TimFriendApplication = FriendApplicationInfo;

/// FriendApplicationInfo 扩展 - 添加 V2TimFriendApplication 兼容属性
extension V2TimFriendApplicationExtension on FriendApplicationInfo {
  /// V2TimFriendApplication 的 userID
  String? get userID => fromUserID;

  /// V2TimFriendApplication 的 nickname
  String? get nickname => fromNickname;

  /// V2TimFriendApplication 的 faceURL
  String? get faceURL => fromFaceURL;

  /// V2TimFriendApplication 的 reqMsg
  String? get addWording => reqMsg;

  /// V2TimFriendApplication 的 createTime
  int? get addTime => createTime;
}

// ============ 消息元素映射 ============

/// V2TimTextElem 映射到 TextElem
typedef V2TimTextElem = TextElem;

/// V2TimImageElem 映射到 PictureElem
typedef V2TimImageElem = PictureElem;

/// V2TimSoundElem 映射到 SoundElem
typedef V2TimSoundElem = SoundElem;

/// V2TimVideoElem 映射到 VideoElem
typedef V2TimVideoElem = VideoElem;

/// V2TimFileElem 映射到 FileElem
typedef V2TimFileElem = FileElem;

/// V2TimLocationElem 映射到 LocationElem
typedef V2TimLocationElem = LocationElem;

/// V2TimFaceElem 映射到 FaceElem
typedef V2TimFaceElem = FaceElem;

/// V2TimCustomElem 映射到 CustomElem
typedef V2TimCustomElem = CustomElem;

/// V2TimMergerElem 映射到 MergeElem
typedef V2TimMergerElem = MergeElem;

/// V2TimGroupTipsElem 映射到 NotificationElem
typedef V2TimGroupTipsElem = NotificationElem;

// ============ 扩展属性 ============

/// Message 扩展 - 添加 V2TimMessage 兼容属性
extension V2TimMessageExtension on Message {
  /// V2TimMessage 的 conversationID
  String? get conversationID {
    if (sessionType == ConversationType.single) {
      return 'single_${recvID ?? sendID}';
    } else if (sessionType == ConversationType.group) {
      return 'group_$groupID';
    } else if (sessionType == ConversationType.notification) {
      return 'notification_$recvID';
    }
    return null;
  }

  /// V2TimMessage 的 msgID
  String? get msgID => clientMsgID;
  set msgID(String? value) => clientMsgID = value;

  /// V2TimMessage 的 timestamp
  int? get timestamp => sendTime;
  set timestamp(int? value) => sendTime = value;

  /// V2TimMessage 的 sender
  String? get sender => sendID;
  set sender(String? value) => sendID = value;

  /// V2TimMessage 的 userID (单聊对方ID)
  String? get userID => sessionType == ConversationType.single ? recvID : null;

  /// V2TimMessage 的 friendRemark
  String? get friendRemark => null; // TODO: 实现好友备注

  /// V2TimMessage 的 nameCard (群名片)
  String? get nameCard => null; // TODO: 实现群名片

  /// V2TimMessage 的 faceUrl
  String? get faceUrl => senderFaceUrl;

  /// V2TimMessage 的 isSelf
  bool get isSelf => sendID == OpenIM.iMManager.userID;

  /// V2TimMessage 的 isRead
  bool get isRead => this.isRead ?? false;

  /// V2TimMessage 的 isPeerRead
  bool get isPeerRead => hasReadTime != null && hasReadTime! > 0;

  /// V2TimMessage 的 priority (消息优先级)
  int get priority => 0; // OpenIM 暂不支持优先级

  /// V2TimMessage 的 cloudCustomData
  String? get cloudCustomData => ex;
  set cloudCustomData(String? value) => ex = value;

  /// V2TimMessage 的 isExcludedFromUnreadCount
  bool get isExcludedFromUnreadCount => false; // TODO: 实现

  /// V2TimMessage 的 isExcludedFromLastMessage
  bool get isExcludedFromLastMessage => false; // TODO: 实现

  /// V2TimMessage 的 id (用于兼容)
  String? get id => clientMsgID;

  /// V2TimMessage 的 random
  int get random => seq ?? 0;

  /// V2TimMessage 的 isOnlineMsg
  bool get isOnlineMsg => false; // TODO: 实现在线消息判断

  /// V2TimMessage 的 isCloudCustomDataSet
  bool get isCloudCustomDataSet => ex != null && ex!.isNotEmpty;

  /// V2TimMessage 的 needReadReceipt
  bool get needReadReceipt => false; // TODO: 实现已读回执需求
}

/// GroupInfo 扩展 - 添加 V2TimGroupInfo 兼容属性
extension V2TimGroupInfoExtension on GroupInfo {
  /// V2TimGroupInfo 的 customInfo
  Map<String, String> get customInfo => {}; // TODO: 实现自定义字段
  set customInfo(Map<String, String> value) {} // 只设置 setter 以避免编译错误

  /// V2TimGroupInfo 的 createTime
  int? get createTime => this.createTime;

  /// V2TimGroupInfo 的 isAllMuted
  bool get isAllMuted => status == GroupStatus.muted;
  set isAllMuted(bool value) =>
      status = value ? GroupStatus.muted : GroupStatus.ok;

  /// V2TimGroupInfo 的 isSupportTopic
  bool get isSupportTopic => false; // OpenIM 暂不支持话题
  set isSupportTopic(bool value) {} // 只设置 setter 以避免编译错误

  /// V2TimGroupInfo 的 recvOpt
  int get recvOpt => 0; // TODO: 实现消息接收选项
  set recvOpt(int value) {} // 只设置 setter 以避免编译错误

  /// V2TimGroupInfo 的 approveOpt
  int get approveOpt => needVerification ?? 0;

  /// V2TimGroupInfo 的 onlineMemberCount
  int get onlineMemberCount => 0; // TODO: 实现在线人数统计

  /// V2TimGroupInfo 的 owner
  String? get owner => ownerUserID;
  set owner(String? value) => ownerUserID = value;

  /// V2TimGroupInfo 的 faceUrl
  String? get faceUrl => faceURL;
  set faceUrl(String? value) => faceURL = value;

  /// V2TimGroupInfo 的 groupAddOpt
  int? get groupAddOpt => needVerification;
  set groupAddOpt(int? value) => needVerification = value;

  /// V2TimGroupInfo 的 role
  int? get role => memberCount;
  set role(int? value) {} // OpenIM 不支持直接设置角色

  /// V2TimGroupInfo 的 joinTime
  int? get joinTime => createTime;
  set joinTime(int? value) {} // OpenIM 不支持直接设置加入时间

  /// V2TimGroupInfo 的 lastInfoTime
  int? get lastInfoTime => createTime;
  set lastInfoTime(int? value) {} // OpenIM 不支持直接设置

  /// V2TimGroupInfo 的 lastMessageTime
  int? get lastMessageTime => createTime;
  set lastMessageTime(int? value) {} // OpenIM 不支持直接设置

  /// V2TimGroupInfo 的 onlineCount
  int? get onlineCount => 0;
  set onlineCount(int? value) {} // OpenIM 不支持直接设置
}

/// GroupMembersInfo 扩展 - 添加 V2TimGroupMemberFullInfo 兼容属性
extension V2TimGroupMemberFullInfoExtension on GroupMembersInfo {
  /// 解析 ex 字段中的 JSON 数据
  Map<String, dynamic> get _exData {
    if (ex != null && ex!.isNotEmpty) {
      try {
        return Map<String, dynamic>.from(jsonDecode(ex!) as Map);
      } catch (e) {
        return {};
      }
    }
    return {};
  }

  /// V2TimGroupMemberFullInfo 的 customInfo - 从 ex 字段获取
  Map<String, String> get customInfo {
    final data = _exData['customInfo'];
    if (data is Map) {
      return Map<String, String>.from(data);
    }
    return {};
  }

  /// V2TimGroupMemberFullInfo 的 role
  int get role => roleLevel ?? GroupRoleLevel.member;
  set role(int value) => roleLevel = value;

  /// V2TimGroupMemberFullInfo 的 muteUntil
  int get muteUntil => muteEndTime ?? 0;
  set muteUntil(int value) => muteEndTime = value;

  /// V2TimGroupMemberFullInfo 的 joinTime
  int get joinTime => this.joinTime ?? 0;

  /// V2TimGroupMemberFullInfo 的 nameCard - 使用 nickname 字段存储群名片
  String? get nameCard => nickname; // 群名片存储在 nickname 字段
  set nameCard(String? value) => nickname = value;
}

/// UserInfo 扩展 - 添加 V2TimUserFullInfo 兼容属性
extension V2TimUserFullInfoExtension on UserInfo {
  /// V2TimUserFullInfo 的 faceUrl
  String? get faceUrl => faceURL;
  set faceUrl(String? value) => faceURL = value;

  /// V2TimUserFullInfo 的 nickName
  String? get nickName => nickname;
  set nickName(String? value) => nickname = value;

  /// 解析 ex 字段中的 JSON 数据
  Map<String, dynamic> get _exData {
    if (ex != null && ex!.isNotEmpty) {
      try {
        return Map<String, dynamic>.from(jsonDecode(ex!) as Map);
      } catch (e) {
        return {};
      }
    }
    return {};
  }

  /// V2TimUserFullInfo 的 customInfo
  Map<String, String> get customInfo {
    final data = _exData['customInfo'];
    if (data is Map) {
      return Map<String, String>.from(data);
    }
    return {};
  }

  /// V2TimUserFullInfo 的 birthday - 从 birth 或 ex 字段获取
  int? get birthday {
    // 首先尝试从 OpenIM 原生的 birth 字段获取
    if (birthday != null) return this.birthday;
    // 否则从 ex 字段获取
    return _exData['birthday'] as int?;
  }

  set birthday(int? value) {
    // 设置时更新 ex 字段
    final data = _exData;
    if (value != null) {
      data['birthday'] = value;
      ex = jsonEncode(data);
    }
  }

  /// V2TimUserFullInfo 的 level - 从 ex 字段获取
  int get level => _exData['level'] as int? ?? 0;
  set level(int value) {
    final data = _exData;
    data['level'] = value;
    ex = jsonEncode(data);
  }

  /// V2TimUserFullInfo 的 role - 从 ex 字段获取
  int get role => _exData['role'] as int? ?? 0;
  set role(int value) {
    final data = _exData;
    data['role'] = value;
    ex = jsonEncode(data);
  }

  /// V2TimUserFullInfo 的 allowType - 从 ex 字段获取
  int get allowType => _exData['allowType'] as int? ?? 0;
  set allowType(int value) {
    final data = _exData;
    data['allowType'] = value;
    ex = jsonEncode(data);
  }

  /// V2TimUserFullInfo 的 selfSignature - 从 ex 字段获取
  String? get selfSignature => _exData['selfSignature'] as String?;
  set selfSignature(String? value) {
    final data = _exData;
    if (value != null) {
      data['selfSignature'] = value;
    } else {
      data.remove('selfSignature');
    }
    ex = jsonEncode(data);
  }
}

/// ConversationInfo 扩展 - 添加 V2TimConversation 兼容属性
extension V2TimConversationExtension on ConversationInfo {
  /// V2TimConversation 的 conversationID
  String get conversationID => this.conversationID;

  /// V2TimConversation 的 type
  int get type => conversationType ?? 0;

  /// V2TimConversation 的 userID
  String? get userID => this.userID;

  /// V2TimConversation 的 groupID
  String? get groupID => this.groupID;

  /// V2TimConversation 的 showName
  String? get showName => this.showName;

  /// V2TimConversation 的 faceUrl
  String? get faceUrl => faceURL;

  /// V2TimConversation 的 lastMessage
  Message? get lastMessage => latestMsg;

  /// V2TimConversation 的 draftText
  String? get draftText => this.draftText;

  /// V2TimConversation 的 draftTimestamp
  int? get draftTimestamp => draftTextTime;

  /// V2TimConversation 的 isPinned
  bool? get isPinned => this.isPinned;

  /// V2TimConversation 的 recvOpt
  int get recvOpt => recvMsgOpt ?? 0;

  /// V2TimConversation 的 groupAtInfoList
  List<dynamic>? get groupAtInfoList => []; // TODO: 实现@信息列表

  /// V2TimConversation 的 orderkey
  int get orderkey => 0; // TODO: 实现排序键

  /// V2TimConversation 的 markList
  List<int>? get markList => []; // TODO: 实现标记列表

  /// V2TimConversation 的 customData
  String? get customData => ex;

  /// V2TimConversation 的 conversationGroupList
  List<String>? get conversationGroupList => []; // TODO: 实现会话分组
}

/// FriendInfo 扩展 - 添加 V2TimFriendInfo 兼容属性
extension V2TimFriendInfoExtension on FriendInfo {
  /// V2TimFriendInfo 的 userID
  String get userID => this.userID ?? '';

  /// V2TimFriendInfo 的 friendRemark
  String? get friendRemark => remark;
  set friendRemark(String? value) => remark = value;

  /// V2TimFriendInfo 的 friendGroups
  List<String>? get friendGroups => []; // TODO: 实现好友分组

  /// V2TimFriendInfo 的 friendCustomInfo
  Map<String, String> get friendCustomInfo => {}; // TODO: 实现自定义字段

  /// V2TimFriendInfo 的 userProfile
  UserInfo? get userProfile => null; // TODO: 返回关联的用户信息
}

// ============ 其他必要的模型 ============

/// V2TimGroupMemberInfo - 群成员简要信息
class V2TimGroupMemberInfo {
  String? userID;
  String? nickName;
  String? nameCard;
  String? faceURL;

  V2TimGroupMemberInfo({
    this.userID,
    this.nickName,
    this.nameCard,
    this.faceURL,
  });

  /// 从 GroupMembersInfo 创建
  factory V2TimGroupMemberInfo.fromGroupMember(GroupMembersInfo member) {
    return V2TimGroupMemberInfo(
      userID: member.userID,
      nickName: member.nickname,
      nameCard: null, // TODO: 实现群名片
      faceURL: member.faceURL,
    );
  }
}

/// V2TimGroupMemberChangeInfo - 群成员变更信息
class V2TimGroupMemberChangeInfo {
  String? userID;
  int? muteTime;

  V2TimGroupMemberChangeInfo({
    this.userID,
    this.muteTime,
  });
}

/// V2TimGroupChangeInfo - 群信息变更
class V2TimGroupChangeInfo {
  int? type;
  String? value;
  String? key;
  bool? boolValue;

  V2TimGroupChangeInfo({
    this.type,
    this.value,
    this.key,
    this.boolValue,
  });
}

/// V2TimMessageReceipt - 消息回执
class V2TimMessageReceipt {
  String? msgID;
  String? userID;
  bool? isPeerRead;
  int? timestamp;
  String? groupID;
  int? readCount;
  int? unreadCount;

  V2TimMessageReceipt({
    this.msgID,
    this.userID,
    this.isPeerRead,
    this.timestamp,
    this.groupID,
    this.readCount,
    this.unreadCount,
  });
}

/// V2TimMessageSearchParam - 消息搜索参数
class V2TimMessageSearchParam {
  String? keywordList;
  int? type;
  String? userID;
  String? groupID;
  int? messageTypeList;
  String? conversationID;
  int? searchTimePosition;
  int? searchTimePeriod;
  int? pageIndex;
  int? pageSize;

  V2TimMessageSearchParam({
    this.keywordList,
    this.type,
    this.userID,
    this.groupID,
    this.messageTypeList,
    this.conversationID,
    this.searchTimePosition,
    this.searchTimePeriod,
    this.pageIndex,
    this.pageSize,
  });
}

/// V2TimMessageListResult - 消息列表结果
class V2TimMessageListResult {
  bool? isFinished;
  List<Message>? messageList;

  V2TimMessageListResult({
    this.isFinished,
    this.messageList,
  });
}

/// V2TimGroupInfoResult - 群信息结果
class V2TimGroupInfoResult {
  int? resultCode;
  String? resultMessage;
  GroupInfo? groupInfo;

  V2TimGroupInfoResult({
    this.resultCode,
    this.resultMessage,
    this.groupInfo,
  });
}

/// V2TimFriendOperationResult - 好友操作结果
class V2TimFriendOperationResult {
  String? userID;
  int? resultCode;
  String? resultInfo;

  V2TimFriendOperationResult({
    this.userID,
    this.resultCode,
    this.resultInfo,
  });
}

/// V2TimFriendGroup - 好友分组
class V2TimFriendGroup {
  String? name;
  List<String>? friendIDList;

  V2TimFriendGroup({
    this.name,
    this.friendIDList,
  });
}

/// V2TimUserStatus - 用户状态
class V2TimUserStatus {
  String? userID;
  int? statusType;
  String? customStatus;

  V2TimUserStatus({
    this.userID,
    this.statusType,
    this.customStatus,
  });
}

/// V2TimReceiveMessageOptInfo - 消息接收选项信息
class V2TimReceiveMessageOptInfo {
  String? userID;
  int? c2CReceiveMessageOpt;
  int? startHour;
  int? startMinute;
  int? startSecond;
  int? startTimeStamp;
  int? duration;
  int? level;

  V2TimReceiveMessageOptInfo({
    this.userID,
    this.c2CReceiveMessageOpt,
    this.startHour,
    this.startMinute,
    this.startSecond,
    this.startTimeStamp,
    this.duration,
    this.level,
  });
}

/// V2TimMessageOnlineUrl - 消息在线URL
class V2TimMessageOnlineUrl {
  String? url;

  V2TimMessageOnlineUrl({this.url});
}

/// V2TimMessageDownloadProgress - 消息下载进度
class V2TimMessageDownloadProgress {
  bool? isFinish;
  bool? isError;
  int? currentSize;
  int? totalSize;
  int? type;
  bool? isSnapshot;
  String? path;
  int? errorCode;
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

/// V2TimMsgCreateInfoResult - 消息创建结果
class V2TimMsgCreateInfoResult {
  String? id;
  Message? messageInfo;

  V2TimMsgCreateInfoResult({
    this.id,
    this.messageInfo,
  });
}

/// V2TimImage - 图片信息
class V2TimImage {
  String? uuid;
  int? type;
  int? size;
  int? width;
  int? height;
  String? url;

  V2TimImage({
    this.uuid,
    this.type,
    this.size,
    this.width,
    this.height,
    this.url,
  });
}

/// SearchGroupMembersParams - 搜索群成员参数
class SearchGroupMembersParams {
  String? groupID;
  List<String>? keywordList;
  bool? isSearchUserID;
  bool? isSearchMemberNickname;
  int? offset;
  int? count;

  SearchGroupMembersParams({
    this.groupID,
    this.keywordList,
    this.isSearchUserID,
    this.isSearchMemberNickname,
    this.offset,
    this.count,
  });
}

/// SearchMessagesParams - 搜索消息参数
class SearchMessagesParams {
  String? conversationID;
  List<String>? keywordList;
  List<String>? senderUserIDList;
  List<int>? messageTypeList;
  int? searchTimePosition;
  int? searchTimePeriod;
  int? pageIndex;
  int? count;

  SearchMessagesParams({
    this.conversationID,
    this.keywordList,
    this.senderUserIDList,
    this.messageTypeList,
    this.searchTimePosition,
    this.searchTimePeriod,
    this.pageIndex,
    this.count,
  });
}
