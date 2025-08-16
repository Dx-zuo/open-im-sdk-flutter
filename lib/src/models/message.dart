import 'dart:io';

import 'package:flutter_openim_sdk/flutter_openim_sdk.dart';

class Message {
  /// 消息ID，唯一标识符
  String? clientMsgID;

  /// 服务器生成的ID
  String? serverMsgID;

  /// 创建时间
  int? createTime;

  /// 发送时间
  int? sendTime;

  /// 会话类型 [ConversationType]
  int? sessionType;

  /// 发送者ID
  String? sendID;

  /// 接收者ID
  String? recvID;

  /// 消息来源
  int? msgFrom;

  /// 消息类型 [MessageType]
  int? contentType;

  /// 平台 [Platform]
  int? senderPlatformID;

  /// 发送者昵称
  String? senderNickname;

  /// 发送者头像
  String? senderFaceUrl;

  /// 群组ID
  String? groupID;

  /// 消息本地扩展字段
  String? localEx;

  /// 消息序列号
  int? seq;

  /// 是否已读
  bool? isRead;

  /// 已读时间
  int? hasReadTime;

  /// 消息发送状态 [MessageStatus]
  int? status;

  /// 是否是回应消息
  bool? isReact;

  /// 是否是外部扩展
  bool? isExternalExtensions;

  /// 离线推送内容
  OfflinePushInfo? offlinePush;

  /// 附加信息
  String? attachedInfo;

  /// 扩展信息
  String? ex;

  /// 自定义扩展信息，目前用于客户端消息时间分段
  Map<String, dynamic> exMap = {};

  /// 图片消息元素
  PictureElem? pictureElem;

  /// 语音消息元素
  SoundElem? soundElem;

  /// 视频消息元素
  VideoElem? videoElem;

  /// 文件消息元素
  FileElem? fileElem;

  /// @消息元素
  AtTextElem? atTextElem;

  /// 位置消息元素
  LocationElem? locationElem;

  /// 自定义消息元素
  CustomElem? customElem;

  /// 引用消息元素
  QuoteElem? quoteElem;

  /// 合并消息元素
  MergeElem? mergeElem;

  /// 通知消息元素
  NotificationElem? notificationElem;

  /// 自定义表情元素
  FaceElem? faceElem;

  /// 附加信息元素
  AttachedInfoElem? attachedInfoElem;

  /// 文本内容元素
  TextElem? textElem;

  /// 名片消息元素
  CardElem? cardElem;

  /// 高级文本元素
  AdvancedTextElem? advancedTextElem;

  /// 输入状态元素
  TypingElem? typingElem;

  // ========== Message兼容性扩展字段开始 ==========
  // 以下字段为Message独有，添加用于实现完全兼容

  /// 消息发送进度，只有多媒体消息才会有，其余消息为100
  int? progress;

  /// 消息发送者好友备注，只有当与消息发送者有好友关系，且给好友设置过备注，才会有值
  String? friendRemark;

  /// 发送者在群中的名片
  String? nameCard;

  /// 消息接收者用户ID (单聊时使用)
  String? userID;

  /// UI消息状态(仅用于UI显示)
  int? uiStatus;

  /// 消息是否接收方已读，仅c2c消息有效
  bool? isPeerRead;

  /// 消息优先级
  int? priority;

  /// 消息的本地自定义字段（string类型），只存在于本地，删除应用后丢失
  String? localCustomData;

  /// 消息的本地自定义字段（int类型），只存在于本地，删除应用后丢失
  int? localCustomInt;

  /// 云端自定义数据
  String? cloudCustomData;

  /// 合并消息random字段
  int? random;

  /// 消息是否计入会话未读数
  bool? isExcludedFromUnreadCount;

  /// 消息是否计入会话lastMessage
  bool? isExcludedFromLastMessage;

  /// 消息是否支持消息扩展
  bool? isSupportMessageExtension;

  /// 来自web的消息，仅在flutter for web时有用
  String? messageFromWeb;

  /// 消息id，仅在createXXXMessage后sendMessage调用异步返回后有效
  String? id;

  /// 是否要群消息已读回执
  bool? needReadReceipt;

  /// 消息是否有风险内容
  bool? hasRiskContent;

  /// 消息撤回原因
  String? revokeReason;

  /// 是否是广播消息
  bool? isBroadcastMessage;

  /// 消息是否本地不打击
  bool? isExcludedFromContentModeration;

  /// 是否在线消息
  bool? isOnlineOnly;

  /// 如果需要转发一条消息，不能直接调用sendMessage接口发送原消息，该字段设置为true再发送
  bool? isForwardMessage;

  /// 指定群消息接收成员（定向消息）
  List<String>? targetGroupMemberList;

  /// 消息元素列表(扩展用)
  List<dynamic> elemList = [];

  /// 是否是当前登录用户的消息
  bool? isSelf;

  // Message兼容元素
  /// 图片消息元素 (Message格式)
  dynamic imageElem;

  /// 群@消息@数组
  List<String>? groupAtUserList;

  /// 时间戳 (兼容Message的timestamp字段)
  int? get timestamp => sendTime;
  set timestamp(int? value) => sendTime = value;

  /// 消息ID (兼容Message的msgID字段)
  String? get msgID => clientMsgID;
  set msgID(String? value) => clientMsgID = value;

  /// 发送者 (兼容Message的sender字段)
  String? get sender => sendID;
  set sender(String? value) => sendID = value;

  /// 发送者昵称 (兼容Message的nickName字段)
  String? get nickName => senderNickname;
  set nickName(String? value) => senderNickname = value;

  /// 发送者头像 (兼容Message的faceUrl字段)
  String? get faceUrl => senderFaceUrl;
  set faceUrl(String? value) => senderFaceUrl = value;

  /// 发送者头像URL (兼容不同命名)
  String? get faceURL => senderFaceUrl;

  /// 消息类型 (兼容Message的elemType字段)
  int get elemType => contentType ?? 0;
  set elemType(int value) => contentType = value;

  // ========== Message兼容性方法开始 ==========

  /// 判断是否是当前登录用户的消息
  /// 兼容Message的getIsSelf逻辑
  bool get getIsSelf {
    // 1. 优先使用已设置的 isSelf 字段
    if (isSelf != null) {
      return isSelf ?? false;
    }

    // 2. 获取当前登录用户 ID
    final currentUserID = OpenIM.iMManager.userID;
    if (currentUserID.isEmpty) {
      return false;
    }

    // 3. 使用 sendID 字段判断
    if (sendID != null && sendID!.isNotEmpty) {
      final isSelfMessage =
          sendID!.toLowerCase() == currentUserID.toLowerCase();
      if (isSelfMessage) {
        // 缓存结果
        isSelf = true;
        return true;
      }
    }

    return false;
  }

  // /// 获取消息内容摘要文本
  // /// 兼容Message的消息内容获取逻辑
  // String getMessageContentText() {
  //   switch (contentType) {
  //     case 101: // 文本消息
  //       return textElem?.text ?? '';
  //     case 102: // 图片消息
  //       return '[图片]';
  //     case 103: // 语音消息
  //       return '[语音]';
  //     case 104: // 视频消息
  //       return '[视频]';
  //     case 105: // 文件消息
  //       return '[文件]';
  //     case 106: // @消息
  //       return atTextElem?.text ?? '';
  //     case 107: // 合并消息
  //       return '[聊天记录]';
  //     case 108: // 名片消息
  //       return '[名片]';
  //     case 109: // 位置消息
  //       return '[位置]';
  //     case 110: // 自定义消息
  //       return '[自定义消息]';
  //     default:
  //       return '[未知消息]';
  //   }
  // }

  // /// 更新消息状态
  // /// 兼容Message的消息状态更新逻辑
  // void updateStatus(int newStatus) {
  //   status = newStatus;
  // }

  // /// 复制消息并更新指定字段
  // /// 兼容Message的copyWith模式
  // Message copyWith({
  //   String? msgID,
  //   int? timestamp,
  //   int? progress,
  //   String? sender,
  //   String? nickName,
  //   String? friendRemark,
  //   String? faceUrl,
  //   String? nameCard,
  //   String? groupID,
  //   String? userID,
  //   int? uiStatus,
  //   int? status,
  //   int? elemType,
  //   bool? isSelf,
  //   bool? isRead,
  //   bool? isPeerRead,
  // }) {
  //   return Message(
  //     clientMsgID: msgID ?? this.clientMsgID,
  //     sendTime: timestamp ?? this.sendTime,
  //     sendID: sender ?? this.sendID,
  //     senderNickname: nickName ?? this.senderNickname,
  //     senderFaceUrl: faceUrl ?? this.senderFaceUrl,
  //     groupID: groupID ?? this.groupID,
  //     status: status ?? this.status,
  //     contentType: elemType ?? this.contentType,
  //     isRead: isRead ?? this.isRead,
  //     // ... 其他字段
  //   );
  // }

  // ========== Message兼容性扩展字段结束 ==========

  Message({
    this.clientMsgID,
    this.serverMsgID,
    this.createTime,
    this.sendTime,
    this.sessionType,
    this.sendID,
    this.recvID,
    this.msgFrom,
    this.contentType,
    this.senderPlatformID,
    this.senderNickname,
    this.senderFaceUrl,
    this.groupID,
    this.localEx,
    this.seq,
    this.isRead,
    this.hasReadTime,
    this.status,
    this.offlinePush,
    this.attachedInfo,
    this.ex,
    this.exMap = const <String, dynamic>{},
    this.pictureElem,
    this.soundElem,
    this.videoElem,
    this.fileElem,
    this.atTextElem,
    this.locationElem,
    this.customElem,
    this.quoteElem,
    this.mergeElem,
    this.notificationElem,
    this.faceElem,
    this.attachedInfoElem,
    this.isExternalExtensions,
    this.isReact,
    this.textElem,
    this.cardElem,
    this.advancedTextElem,
    this.typingElem,
  });

  Message.fromJson(Map<String, dynamic> json) {
    clientMsgID = json['clientMsgID'];
    serverMsgID = json['serverMsgID'];
    createTime = json['createTime'];
    sendTime = json['sendTime'];
    sendID = json['sendID'];
    recvID = json['recvID'];
    msgFrom = json['msgFrom'];
    contentType = json['contentType'];
    senderPlatformID = json['senderPlatformID'];
    senderNickname = json['senderNickname'];
    senderFaceUrl = json['senderFaceUrl'];
    groupID = json['groupID'];
    localEx = json['localEx'];
    seq = json['seq'];
    isRead = json['isRead'];
    status = json['status'];
    offlinePush = json['offlinePush'] != null
        ? OfflinePushInfo.fromJson(json['offlinePush'])
        : null;
    attachedInfo = json['attachedInfo'];
    ex = json['ex'];
    exMap = json['exMap'] ?? {};
    sessionType = json['sessionType'];
    pictureElem = json['pictureElem'] != null
        ? PictureElem.fromJson(json['pictureElem'])
        : null;
    soundElem = json['soundElem'] != null
        ? SoundElem.fromJson(json['soundElem'])
        : null;
    videoElem = json['videoElem'] != null
        ? VideoElem.fromJson(json['videoElem'])
        : null;
    fileElem =
        json['fileElem'] != null ? FileElem.fromJson(json['fileElem']) : null;
    atTextElem = json['atTextElem'] != null
        ? AtTextElem.fromJson(json['atTextElem'])
        : null;
    locationElem = json['locationElem'] != null
        ? LocationElem.fromJson(json['locationElem'])
        : null;

    customElem = json['customElem'] != null
        ? CustomElem.fromJson(json['customElem'])
        : null;
    quoteElem = json['quoteElem'] != null
        ? QuoteElem.fromJson(json['quoteElem'])
        : null;
    mergeElem = json['mergeElem'] != null
        ? MergeElem.fromJson(json['mergeElem'])
        : null;
    notificationElem = json['notificationElem'] != null
        ? NotificationElem.fromJson(json['notificationElem'])
        : null;
    faceElem =
        json['faceElem'] != null ? FaceElem.fromJson(json['faceElem']) : null;
    attachedInfoElem = json['attachedInfoElem'] != null
        ? AttachedInfoElem.fromJson(json['attachedInfoElem'])
        : null;
    hasReadTime = json['hasReadTime'] ?? attachedInfoElem?.hasReadTime;
    isExternalExtensions = json['isExternalExtensions'];
    isReact = json['isReact'];
    textElem =
        json['textElem'] != null ? TextElem.fromJson(json['textElem']) : null;
    cardElem =
        json['cardElem'] != null ? CardElem.fromJson(json['cardElem']) : null;
    advancedTextElem = json['advancedTextElem'] != null
        ? AdvancedTextElem.fromJson(json['advancedTextElem'])
        : null;
    typingElem = json['typingElem'] != null
        ? TypingElem.fromJson(json['typingElem'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['clientMsgID'] = clientMsgID;
    data['serverMsgID'] = serverMsgID;
    data['createTime'] = createTime;
    data['sendTime'] = sendTime;
    data['sendID'] = sendID;
    data['recvID'] = recvID;
    data['msgFrom'] = msgFrom;
    data['contentType'] = contentType;
    data['senderPlatformID'] = senderPlatformID;
    data['senderNickname'] = senderNickname;
    data['senderFaceUrl'] = senderFaceUrl;
    data['groupID'] = groupID;
    data['localEx'] = localEx;
    data['seq'] = seq;
    data['isRead'] = isRead;
    data['hasReadTime'] = hasReadTime;
    data['status'] = status;
    data['offlinePush'] = offlinePush?.toJson();
    data['attachedInfo'] = attachedInfo;
    data['ex'] = ex;
    data['exMap'] = exMap;
    data['sessionType'] = sessionType;
    data['pictureElem'] = pictureElem?.toJson();
    data['soundElem'] = soundElem?.toJson();
    data['videoElem'] = videoElem?.toJson();
    data['fileElem'] = fileElem?.toJson();
    data['atTextElem'] = atTextElem?.toJson();
    data['locationElem'] = locationElem?.toJson();
    data['customElem'] = customElem?.toJson();
    data['quoteElem'] = quoteElem?.toJson();
    data['mergeElem'] = mergeElem?.toJson();
    data['notificationElem'] = notificationElem?.toJson();
    data['faceElem'] = faceElem?.toJson();
    data['attachedInfoElem'] = attachedInfoElem?.toJson();
    data['isExternalExtensions'] = isExternalExtensions;
    data['isReact'] = isReact;
    data['textElem'] = textElem?.toJson();
    data['cardElem'] = cardElem?.toJson();
    data['advancedTextElem'] = advancedTextElem?.toJson();
    data['typingElem'] = typingElem?.toJson();

    // Message兼容字段的JSON序列化 (注释状态)
    // data['progress'] = progress;
    // data['friendRemark'] = friendRemark;
    // data['nameCard'] = nameCard;
    // data['userID'] = userID;
    // data['uiStatus'] = uiStatus;
    // data['isPeerRead'] = isPeerRead;
    // data['priority'] = priority;
    // data['localCustomData'] = localCustomData;
    // data['localCustomInt'] = localCustomInt;
    // data['cloudCustomData'] = cloudCustomData;
    // data['random'] = random;
    // data['isExcludedFromUnreadCount'] = isExcludedFromUnreadCount;
    // data['isExcludedFromLastMessage'] = isExcludedFromLastMessage;
    // data['isSupportMessageExtension'] = isSupportMessageExtension;
    // data['messageFromWeb'] = messageFromWeb;
    // data['id'] = id;
    // data['needReadReceipt'] = needReadReceipt;
    // data['hasRiskContent'] = hasRiskContent;
    // data['revokeReason'] = revokeReason;
    // data['isBroadcastMessage'] = isBroadcastMessage;
    // data['isExcludedFromContentModeration'] = isExcludedFromContentModeration;
    // data['isOnlineOnly'] = isOnlineOnly;
    // data['isForwardMessage'] = isForwardMessage;
    // data['targetGroupMemberList'] = targetGroupMemberList;
    // data['elemList'] = elemList;
    // data['isSelf'] = isSelf;

    // 兼容Message字段映射
    // data['msgID'] = clientMsgID;
    // data['timestamp'] = sendTime;
    // data['sender'] = sendID;
    // data['nickName'] = senderNickname;
    // data['faceUrl'] = senderFaceUrl;
    // data['elemType'] = contentType;

    return data;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Message &&
          runtimeType == other.runtimeType &&
          clientMsgID == other.clientMsgID;

  @override
  int get hashCode => clientMsgID.hashCode;

  void update(Message message) {
    if (this != message) return;
    serverMsgID = message.serverMsgID;
    createTime = message.createTime;
    sendTime = message.sendTime;
    sendID = message.sendID;
    recvID = message.recvID;
    msgFrom = message.msgFrom;
    contentType = message.contentType;
    senderPlatformID = message.senderPlatformID;
    senderNickname = message.senderNickname;
    senderFaceUrl = message.senderFaceUrl;
    groupID = message.groupID;
    // content = message.content;
    seq = message.seq;
    isRead = message.isRead;
    hasReadTime = message.hasReadTime;
    status = message.status;
    offlinePush = message.offlinePush;
    attachedInfo = message.attachedInfo;
    ex = message.ex;
    exMap = message.exMap;
    sessionType = message.sessionType;
    pictureElem = message.pictureElem;
    soundElem = message.soundElem;
    videoElem = message.videoElem;
    fileElem = message.fileElem;
    atTextElem = message.atTextElem;
    locationElem = message.locationElem;
    customElem = message.customElem;
    quoteElem = message.quoteElem;
    mergeElem = message.mergeElem;
    notificationElem = message.notificationElem;
    faceElem = message.faceElem;
    attachedInfoElem = message.attachedInfoElem;
    textElem = message.textElem;
    cardElem = message.cardElem;
    advancedTextElem = message.advancedTextElem;
    typingElem = message.typingElem;
  }

  /// 单聊消息
  bool get isSingleChat => sessionType == ConversationType.single;

  /// 群聊消息
  bool get isGroupChat =>
      sessionType == ConversationType.group ||
      sessionType == ConversationType.superGroup;
}

/// 图片消息内容
class PictureElem {
  /// 原始路径
  String? sourcePath;

  /// 原图对象
  PictureInfo? sourcePicture;

  /// 大图对象
  PictureInfo? bigPicture;

  /// 缩略图对象
  PictureInfo? snapshotPicture;

  PictureElem(
      {this.sourcePath,
      this.sourcePicture,
      this.bigPicture,
      this.snapshotPicture});

  PictureElem.fromJson(Map<String, dynamic> json) {
    sourcePath = json['sourcePath'];
    sourcePicture = json['sourcePicture'] != null
        ? PictureInfo.fromJson(json['sourcePicture'])
        : null;
    bigPicture = json['bigPicture'] != null
        ? PictureInfo.fromJson(json['bigPicture'])
        : null;
    snapshotPicture = json['snapshotPicture'] != null
        ? PictureInfo.fromJson(json['snapshotPicture'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['sourcePath'] = sourcePath;
    if (sourcePicture != null) {
      data['sourcePicture'] = sourcePicture?.toJson();
    }
    if (bigPicture != null) {
      data['bigPicture'] = bigPicture?.toJson();
    }
    if (snapshotPicture != null) {
      data['snapshotPicture'] = snapshotPicture?.toJson();
    }
    return data;
  }
}

/// 图片信息
class PictureInfo {
  /// ID
  String? uuid;

  /// 图片MIME类型
  String? type;

  /// 大小
  int? size;

  /// 宽度
  int? width;

  /// 高度
  int? height;

  /// 图片URL
  String? url;

  PictureInfo(
      {this.uuid, this.type, this.size, this.width, this.height, this.url});

  PictureInfo.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    type = json['type'];
    size = json['size'];
    width = json['width'];
    height = json['height'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['uuid'] = uuid;
    data['type'] = type;
    data['size'] = size;
    data['width'] = width;
    data['height'] = height;
    data['url'] = url;
    return data;
  }
}

/// 语音消息内容
class SoundElem {
  /// ID
  String? uuid;

  /// 原始路径
  String? soundPath;

  /// URL地址
  String? sourceUrl;

  /// 大小
  int? dataSize;

  /// 时长(秒)
  int? duration;

  SoundElem(
      {this.uuid,
      this.soundPath,
      this.sourceUrl,
      this.dataSize,
      this.duration});

  SoundElem.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    soundPath = json['soundPath'];
    sourceUrl = json['sourceUrl'];
    dataSize = json['dataSize'];
    duration = json['duration'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['uuid'] = uuid;
    data['soundPath'] = soundPath;
    data['sourceUrl'] = sourceUrl;
    data['dataSize'] = dataSize;
    data['duration'] = duration;
    return data;
  }
}

/// 视频消息内容
class VideoElem {
  /// 视频路径
  String? videoPath;

  /// 唯一ID
  String? videoUUID;

  String? get uuid {
    return videoUUID ?? "";
  }

  /// 视频URL地址
  String? videoUrl;

  String? get localVideoUrl {
    return videoUrl;
  }

  /// MIME类型
  String? videoType;

  /// 大小
  int? videoSize;

  /// 时长(秒)
  int? duration;

  /// 快照路径
  String? snapshotPath;

  /// 快照唯一ID
  String? snapshotUUID;

  /// 快照大小
  int? snapshotSize;

  /// 快照URL地址
  String? snapshotUrl;

  String? get localSnapshotUrl {
    return snapshotUrl;
  }

  /// 快照宽度
  int? snapshotWidth;

  /// 快照高度
  int? snapshotHeight;

  VideoElem(
      {this.videoPath,
      this.videoUUID,
      this.videoUrl,
      this.videoType,
      this.videoSize,
      this.duration,
      this.snapshotPath,
      this.snapshotUUID,
      this.snapshotSize,
      this.snapshotUrl,
      this.snapshotWidth,
      this.snapshotHeight});

  VideoElem.fromJson(Map<String, dynamic> json) {
    videoPath = json['videoPath'];
    videoUUID = json['videoUUID'];
    videoUrl = json['videoUrl'];
    videoType = json['videoType'];
    videoSize = json['videoSize'];
    duration = json['duration'];
    snapshotPath = json['snapshotPath'];
    snapshotUUID = json['snapshotUUID'];
    snapshotSize = json['snapshotSize'];
    snapshotUrl = json['snapshotUrl'];
    snapshotWidth = json['snapshotWidth'];
    snapshotHeight = json['snapshotHeight'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['videoPath'] = videoPath;
    data['videoUUID'] = videoUUID;
    data['videoUrl'] = videoUrl;
    data['videoType'] = videoType;
    data['videoSize'] = videoSize;
    data['duration'] = duration;
    data['snapshotPath'] = snapshotPath;
    data['snapshotUUID'] = snapshotUUID;
    data['snapshotSize'] = snapshotSize;
    data['snapshotUrl'] = snapshotUrl;
    data['snapshotWidth'] = snapshotWidth;
    data['snapshotHeight'] = snapshotHeight;
    return data;
  }
}

/// 文件消息内容
class FileElem {
  /// 文件路径
  String? filePath;

  /// 唯一ID
  String? uuid;

  /// 文件URL地址
  String? sourceUrl;

  /// 文件名
  String? fileName;

  /// 文件大小
  int? fileSize;

  FileElem({filePath, uuid, sourceUrl, fileName, fileSize});

  FileElem.fromJson(Map<String, dynamic> json) {
    filePath = json['filePath'];
    uuid = json['uuid'];
    sourceUrl = json['sourceUrl'];
    fileName = json['fileName'];
    fileSize = json['fileSize'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['filePath'] = filePath;
    data['uuid'] = uuid;
    data['sourceUrl'] = sourceUrl;
    data['fileName'] = fileName;
    data['fileSize'] = fileSize;
    return data;
  }
}

/// @消息内容
class AtTextElem {
  /// 消息内容
  String? text;

  /// 消息中提及的用户ID列表
  List<String>? atUserList;

  /// 是否包含对自己的提及
  bool? isAtSelf;

  /// 消息中提及的用户ID和昵称列表，用于在消息内容中将用户ID替换为昵称
  List<AtUserInfo>? atUsersInfo;

  /// 回复并@别人时，被回复的消息
  Message? quoteMessage;

  AtTextElem({
    text,
    atUserList,
    isAtSelf,
    atUsersInfo,
    quoteMessage,
  });

  AtTextElem.fromJson(Map<String, dynamic> json) {
    text = json['text'];
    if (json['atUserList'] is List) {
      atUserList = (json['atUserList'] as List).map((e) => '$e').toList();
    }
    isAtSelf = json['isAtSelf'];
    if (json['atUsersInfo'] is List) {
      atUsersInfo = (json['atUsersInfo'] as List)
          .map((e) => AtUserInfo.fromJson(e))
          .toList();
    }
    quoteMessage = null != json['quoteMessage']
        ? Message.fromJson(json['quoteMessage'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['text'] = text;
    data['atUserList'] = atUserList;
    data['isAtSelf'] = isAtSelf;
    data['atUsersInfo'] = atUsersInfo?.map((e) => e.toJson()).toList();
    data['quoteMessage'] = quoteMessage?.toJson();
    return data;
  }
}

/// Location Message
class LocationElem {
  /// Location description
  String? description;

  /// 经度
  double? longitude;

  /// 纬度
  double? latitude;

  LocationElem({description, longitude, latitude});

  LocationElem.fromJson(Map<String, dynamic> json) {
    description = json['description'];
    if (json['longitude'] is int) {
      longitude = (json['longitude'] as int).toDouble();
    } else {
      longitude = json['longitude'];
    }

    if (json['latitude'] is int) {
      latitude = (json['latitude'] as int).toDouble();
    } else {
      latitude = json['latitude'];
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['description'] = description;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    return data;
  }
}

/// Custom Message
class CustomElem {
  /// 自定义数据
  String? data;

  /// Extended content
  String? extension;

  /// Description
  String? description;

  CustomElem({data, extension, description});

  CustomElem.fromJson(Map<String, dynamic> json) {
    data = json['data'];
    extension = json['extension'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['data'] = data;
    data['extension'] = extension;
    data['description'] = description;
    return data;
  }
}

/// Quoted Message (Reply to a message)
class QuoteElem {
  /// Reply content
  String? text;

  /// The message being replied to
  Message? quoteMessage;

  QuoteElem({text, quoteMessage});

  QuoteElem.fromJson(Map<String, dynamic> json) {
    text = json['text'];
    if (json['quoteMessage'] is Map) {
      quoteMessage = Message.fromJson(json['quoteMessage']);
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['text'] = text;
    data['quoteMessage'] = quoteMessage?.toJson();
    return data;
  }
}

/// Merged Message Body
class MergeElem {
  /// 标题
  String? title;

  /// Summary
  List<String>? abstractList;

  /// List of specific messages to merge
  List<Message>? multiMessage;

  MergeElem({title, abstractList, multiMessage});

  MergeElem.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    if (json['abstractList'] is List) {
      abstractList = json['abstractList'].cast<String>();
    }
    if (json['multiMessage'] is List) {
      multiMessage = (json['multiMessage'] as List)
          .map((e) => Message.fromJson(e))
          .toList();
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['title'] = title;
    data['abstractList'] = abstractList;
    data['multiMessage'] = multiMessage?.map((e) => e.toJson()).toList();
    return data;
  }
}

/// Notification
class NotificationElem {
  /// Details
  String? detail;

  /// Default tips
  String? defaultTips;

  NotificationElem({detail, defaultTips});

  NotificationElem.fromJson(Map<String, dynamic> json) {
    detail = json['detail'];
    defaultTips = json['defaultTips'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['detail'] = detail;
    data['defaultTips'] = defaultTips;
    return data;
  }
}

/// Emoticon
class FaceElem {
  /// Position emoticon, user-defined embedded emoticon for peer-to-peer communication
  int? index;

  /// Other emoticons, such as URL emoticons directly returning the URL
  String? data;

  FaceElem({index, data});

  FaceElem.fromJson(Map<String, dynamic> json) {
    index = json['index'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['index'] = index;
    data['data'] = data;
    return data;
  }
}

/// Additional Information
class AttachedInfoElem {
  /// Group message read information
  GroupHasReadInfo? groupHasReadInfo;

  /// Whether it is a private chat message (burn after reading message), valid for one-on-one chats
  bool? isPrivateChat;

  /// Read time
  int? hasReadTime;

  /// Reading duration in seconds
  /// That is, it triggers destruction after burnDuration seconds from the hasReadTime time
  int? burnDuration;

  /// Do not send offline push notifications
  bool? notSenderNotificationPush;

  AttachedInfoElem({
    groupHasReadInfo,
    isPrivateChat,
    hasReadTime,
    burnDuration,
    notSenderNotificationPush,
  });

  AttachedInfoElem.fromJson(Map<String, dynamic> json) {
    groupHasReadInfo = json['groupHasReadInfo'] == null
        ? null
        : GroupHasReadInfo.fromJson(json['groupHasReadInfo']);
    isPrivateChat = json['isPrivateChat'];
    hasReadTime = json['hasReadTime'];
    burnDuration = json['burnDuration'];
    notSenderNotificationPush = json['notSenderNotificationPush'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['groupHasReadInfo'] = groupHasReadInfo?.toJson();
    data['isPrivateChat'] = isPrivateChat;
    data['hasReadTime'] = hasReadTime;
    data['burnDuration'] = burnDuration;
    data['notSenderNotificationPush'] = notSenderNotificationPush;
    return data;
  }
}

class TextElem {
  String? content;

  TextElem({content});

  TextElem.fromJson(Map<String, dynamic> json) {
    content = json['content'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['content'] = content;
    return data;
  }
}

class CardElem {
  String? userID;
  String? nickname;
  String? faceURL;
  String? ex;

  CardElem({userID, nickname, faceURL, ex});

  CardElem.fromJson(Map<String, dynamic> json) {
    userID = json['userID'];
    nickname = json['nickname'];
    faceURL = json['faceURL'];
    ex = json['ex'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['userID'] = userID;
    data['nickname'] = nickname;
    data['faceURL'] = faceURL;
    data['ex'] = ex;
    return data;
  }
}

class TypingElem {
  String? msgTips;

  TypingElem({msgTips});

  TypingElem.fromJson(Map<String, dynamic> json) {
    msgTips = json['msgTips'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['msgTips'] = msgTips;
    return data;
  }
}

class AdvancedTextElem {
  String? text;
  List<MessageEntity>? messageEntityList;

  AdvancedTextElem({text, messageEntityList});

  AdvancedTextElem.fromJson(Map<String, dynamic> json) {
    text = json['text'];
    messageEntityList = json['messageEntityList'] == null
        ? null
        : (json['messageEntityList'] as List)
            .map((e) => MessageEntity.fromJson(e))
            .toList();
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['text'] = text;
    data['messageEntityList'] =
        messageEntityList?.map((e) => e.toJson()).toList();
    return data;
  }
}

class MessageEntity {
  String? type;
  int? offset;
  int? length;
  String? url;
  String? ex;

  MessageEntity({type, offset, length, url, ex});

  MessageEntity.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    offset = json['offset'];
    length = json['length'];
    url = json['url'];
    ex = json['ex'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['type'] = type;
    data['offset'] = offset;
    data['length'] = length;
    data['url'] = url;
    data['ex'] = ex;
    return data;
  }
}

/// Group message read information
class GroupHasReadInfo {
  /// Total number of reads
  int? hasReadCount;

  int? unreadCount;

  GroupHasReadInfo.fromJson(Map<String, dynamic> json) {
    hasReadCount = json['hasReadCount'] ?? 0;
    unreadCount = json['unreadCount'] ?? 0;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['hasReadCount'] = hasReadCount;
    data['unreadCount'] = unreadCount;
    return data;
  }
}

/// Message read receipt information
class ReadReceiptInfo {
  /// Sender ID
  String? userID;

  /// Group ID
  String? groupID;

  /// List of clientMsgIDs for read messages
  List<String>? msgIDList;

  /// Read time
  int? readTime;

  /// Message source
  int? msgFrom;

  /// Message type [MessageType]
  int? contentType;

  /// Conversation type [ConversationType]
  int? sessionType;

  ReadReceiptInfo(
      {userID,
      groupID,
      msgIDList,
      readTime,
      msgFrom,
      contentType,
      sessionType});

  ReadReceiptInfo.fromJson(Map<String, dynamic> json) {
    userID = json['uid'] ?? json['userID'];
    groupID = json['groupID'];
    if (json['msgIDList'] is List) {
      msgIDList = (json['msgIDList'] as List).map((e) => '$e').toList();
    }
    readTime = json['readTime'];
    msgFrom = json['msgFrom'];
    contentType = json['contentType'];
    sessionType = json['sessionType'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['userID'] = userID;
    data['msgIDList'] = msgIDList;
    data['readTime'] = readTime;
    data['msgFrom'] = msgFrom;
    data['contentType'] = contentType;
    data['sessionType'] = sessionType;
    return data;
  }
}

/// Offline push information
class OfflinePushInfo {
  /// Notification title
  String? title;

  /// Notification description
  String? desc;

  /// Extended content
  String? ex;

  /// iOS-specific
  String? iOSPushSound;

  /// iOS-specific
  bool? iOSBadgeCount;

  OfflinePushInfo({title, desc, ex, iOSPushSound, iOSBadgeCount});

  OfflinePushInfo.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    desc = json['desc'];
    ex = json['ex'];
    iOSPushSound = json['iOSPushSound'];
    iOSBadgeCount = json['iOSBadgeCount'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['title'] = title;
    data['desc'] = desc;
    data['ex'] = ex;
    data['iOSPushSound'] = iOSPushSound;
    data['iOSBadgeCount'] = iOSBadgeCount;
    return data;
  }
}

/// @ message user ID and nickname relationship object
class AtUserInfo {
  /// User ID who was @ mentioned
  String? atUserID;

  /// User nickname who was @ mentioned
  String? groupNickname;

  AtUserInfo({atUserID, groupNickname});

  AtUserInfo.fromJson(Map<String, dynamic> json) {
    atUserID = json['atUserID'];
    groupNickname = json['groupNickname'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['atUserID'] = atUserID;
    data['groupNickname'] = groupNickname;
    return data;
  }
}

/// Message revocation details
class RevokedInfo {
  /// Revoker's ID
  String? revokerID;

  /// Revoker's group role [GroupRoleLevel]
  int? revokerRole;

  /// Revoker's nickname
  String? revokerNickname;

  /// Message ID
  String? clientMsgID;

  /// Revocation time
  int? revokeTime;

  /// Message sending time
  int? sourceMessageSendTime;

  /// Message sender
  String? sourceMessageSendID;

  /// Message sender's nickname
  String? sourceMessageSenderNickname;

  /// Conversation type [ConversationType]
  int? sessionType;

  RevokedInfo({
    revokerID,
    revokerRole,
    revokerNickname,
    clientMsgID,
    revokeTime,
    sourceMessageSendTime,
    sourceMessageSendID,
    sourceMessageSenderNickname,
    sessionType,
  });

  RevokedInfo.fromJson(Map<String, dynamic> json) {
    revokerID = json['revokerID'];
    revokerRole = json['revokerRole'];
    revokerNickname = json['revokerNickname'];
    clientMsgID = json['clientMsgID'];
    revokeTime = json['revokeTime'];
    sourceMessageSendTime = json['sourceMessageSendTime'];
    sourceMessageSendID = json['sourceMessageSendID'];
    sourceMessageSenderNickname = json['sourceMessageSenderNickname'];
    sessionType = json['sessionType'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['revokerID'] = revokerID;
    data['revokerRole'] = revokerRole;
    data['revokerNickname'] = revokerNickname;
    data['clientMsgID'] = clientMsgID;
    data['revokeTime'] = revokeTime;
    data['sourceMessageSendTime'] = sourceMessageSendTime;
    data['sourceMessageSendID'] = sourceMessageSendID;
    data['sourceMessageSenderNickname'] = sourceMessageSenderNickname;
    data['sessionType'] = sessionType;
    return data;
  }
}

class AdvancedMessage {
  List<Message>? messageList;
  bool? isEnd;
  int? errCode;
  String? errMsg;
  int? lastMinSeq;

  AdvancedMessage({
    messageList,
    isEnd,
    errCode,
    errMsg,
    lastMinSeq,
  });

  AdvancedMessage.fromJson(Map<String, dynamic> json) {
    messageList = json['messageList'] == null
        ? null
        : (json['messageList'] as List)
            .map((e) => Message.fromJson(e))
            .toList();
    isEnd = json['isEnd'];
    errCode = json['errCode'];
    errMsg = json['errMsg'];
    lastMinSeq = json['lastMinSeq'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['messageList'] = messageList?.map((e) => e.toJson()).toList();
    data['isEnd'] = isEnd;
    data['errCode'] = errCode;
    data['errMsg'] = errMsg;
    data['lastMinSeq'] = lastMinSeq;
    return data;
  }
}

class RichMessageInfo {
  String? type;
  int? offset;
  int? length;
  String? url;
  String? info;

  RichMessageInfo({
    type,
    offset,
    length,
    url,
    info,
  });

  RichMessageInfo.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    offset = json['offset'];
    length = json['length'];
    url = json['url'];
    info = json['info'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['type'] = type;
    data['offset'] = offset;
    data['length'] = length;
    data['url'] = url;
    data['info'] = info;
    return data;
  }
}

class UserExInfo {
  String? userID;
  String? ex;

  UserExInfo({userID, ex});

  UserExInfo.fromJson(Map<String, dynamic> json) {
    userID = json['userID'];
    ex = json['ex'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['userID'] = userID;
    data['ex'] = ex;
    return data;
  }
}
