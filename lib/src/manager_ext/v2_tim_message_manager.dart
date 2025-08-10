/// V2Tim 消息管理器 - 提供消息相关功能
///
/// 实现 Tencent Cloud Chat SDK 的消息管理接口

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import '../../flutter_openim_sdk.dart';
import '../models_ext/v2_tim_models.dart';
import '../models_ext/v2_tim_callbacks.dart';
import 'openim_api_wrapper.dart';

/// V2TimMessageManager - 消息管理器
class V2TimMessageManager {
  /// 添加高级消息监听器
  void addAdvancedMsgListener({
    required V2TimAdvancedMsgListener listener,
  }) {
    V2TimListenerManager().addAdvancedMsgListener(listener);
  }

  /// 移除高级消息监听器
  void removeAdvancedMsgListener({
    V2TimAdvancedMsgListener? listener,
  }) {
    if (listener != null) {
      V2TimListenerManager().removeAdvancedMsgListener(listener);
    }
  }

  // ============ 创建消息 ============

  /// 创建文本消息
  Future<V2TimValueCallback<V2TimMessage>> createTextMessage({
    required String text,
  }) async {
    try {
      final message = await OpenIM.iMManager.messageManager.createTextMessage(
        text: text,
      );
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 创建定向文本消息
  Future<V2TimValueCallback<V2TimMessage>> createTargetedGroupMessage({
    required String text,
    required List<String> receiverList,
  }) async {
    try {
      final message = await OpenIM.iMManager.messageManager.createTextMessage(
        text: text,
      );
      // TODO: 设置定向接收者
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 创建自定义消息
  Future<V2TimValueCallback<V2TimMessage>> createCustomMessage({
    required String data,
    String? description,
    String? extension,
  }) async {
    try {
      final message = await OpenIM.iMManager.messageManager.createCustomMessage(
        data: data,
        extension: extension ?? '',
        description: description ?? '',
      );
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 创建图片消息
  Future<V2TimValueCallback<V2TimMessage>> createImageMessage({
    required String imagePath,
  }) async {
    try {
      final message =
          await OpenIM.iMManager.messageManager.createImageMessageFromFullPath(
        imagePath: imagePath,
      );
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 创建语音消息
  Future<V2TimValueCallback<V2TimMessage>> createSoundMessage({
    required String soundPath,
    required int duration,
  }) async {
    try {
      final message =
          await OpenIM.iMManager.messageManager.createSoundMessageFromFullPath(
        soundPath: soundPath,
        duration: duration,
      );
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 创建视频消息
  Future<V2TimValueCallback<V2TimMessage>> createVideoMessage({
    required String videoPath,
    required String type,
    required int duration,
    required String snapshotPath,
  }) async {
    try {
      final message =
          await OpenIM.iMManager.messageManager.createVideoMessageFromFullPath(
        videoPath: videoPath,
        videoType: type,
        duration: duration,
        snapshotPath: snapshotPath,
      );
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 创建文件消息
  Future<V2TimValueCallback<V2TimMessage>> createFileMessage({
    required String filePath,
    String? fileName,
  }) async {
    try {
      final message =
          await OpenIM.iMManager.messageManager.createFileMessageFromFullPath(
        filePath: filePath,
        fileName: fileName ?? filePath.split('/').last,
      );
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 创建位置消息
  Future<V2TimValueCallback<V2TimMessage>> createLocationMessage({
    required String desc,
    required double longitude,
    required double latitude,
  }) async {
    try {
      final message =
          await OpenIM.iMManager.messageManager.createLocationMessage(
        description: desc,
        longitude: longitude,
        latitude: latitude,
      );
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 创建表情消息
  Future<V2TimValueCallback<V2TimMessage>> createFaceMessage({
    required int index,
    required String data,
  }) async {
    try {
      final message = await OpenIM.iMManager.messageManager.createFaceMessage(
        index: index,
        data: data,
      );
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 创建合并消息
  Future<V2TimValueCallback<V2TimMessage>> createMergerMessage({
    required List<V2TimMessage> msgIDList,
    required String title,
    required List<String> abstractList,
    required String compatibleText,
  }) async {
    try {
      // OpenIM 不支持 createMergeMessage，暂时返回普通文本消息
      final message = await OpenIM.iMManager.messageManager.createTextMessage(
        text: compatibleText,
      );
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 创建转发消息
  Future<V2TimValueCallback<V2TimMessage>> createForwardMessage({
    required V2TimMessage message,
  }) async {
    try {
      final forwardMessage =
          await OpenIM.iMManager.messageManager.createForwardMessage(
        message: message,
      );
      return V2TimValueCallback.success(forwardMessage);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 创建@消息
  Future<V2TimValueCallback<V2TimMessage>> createTextAtMessage({
    required String text,
    required List<String> atUserList,
  }) async {
    try {
      final message = await OpenIM.iMManager.messageManager.createTextAtMessage(
        text: text,
        atUserIDList: atUserList,
        atUserInfoList: [], // TODO: 填充用户信息
        quoteMessage: null,
      );
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  // ============ 发送消息 ============

  /// 发送消息
  Future<V2TimValueCallback<V2TimMessage>> sendMessage({
    required V2TimMessage message,
    required String receiver,
    required String groupID,
    int priority = 0,
    bool onlineUserOnly = false,
    V2TimOfflinePushInfo? offlinePushInfo,
  }) async {
    try {
      final result = await OpenIM.iMManager.messageManager.sendMessage(
        message: message,
        offlinePushInfo:
            _convertOfflinePushInfo(offlinePushInfo) ?? OfflinePushInfo(),
        userID: receiver.isNotEmpty ? receiver : null,
        groupID: groupID.isNotEmpty ? groupID : null,
      );
      return V2TimValueCallback.success(result);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 重发消息
  Future<V2TimValueCallback<V2TimMessage>> reSendMessage({
    required V2TimMessage message,
    bool onlineUserOnly = false,
  }) async {
    try {
      // OpenIM 没有 reSendMessage，使用 sendMessage 重发
      final result = await OpenIM.iMManager.messageManager.sendMessage(
        message: message,
        offlinePushInfo: OfflinePushInfo(),
      );
      return V2TimValueCallback.success(result);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 设置 C2C 消息已读回执
  Future<V2TimCallback> setC2CReceiveMessageOpt({
    required List<String> userIDList,
    required int opt,
  }) async {
    try {
      // TODO: 实现 C2C 消息接收选项
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 获取 C2C 消息已读回执
  Future<V2TimValueCallback<List<V2TimReceiveMessageOptInfo>>>
      getC2CReceiveMessageOpt({
    required List<String> userIDList,
  }) async {
    try {
      // TODO: 实现获取 C2C 消息接收选项
      return V2TimValueCallback.success([]);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 设置群消息已读回执
  Future<V2TimCallback> setGroupReceiveMessageOpt({
    required String groupID,
    required int opt,
  }) async {
    try {
      await OpenIM.iMManager.conversationManager.setConversationRecvMessageOpt(
        conversationID: 'group_$groupID',
        status: opt,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  // ============ 获取消息 ============

  /// 获取历史消息
  Future<V2TimValueCallback<V2TimMessageListResult>> getHistoryMessageList({
    int getType = 0,
    String? userID,
    String? groupID,
    int count = 20,
    V2TimMessage? lastMsg,
  }) async {
    try {
      String conversationID = '';
      if (userID != null && userID.isNotEmpty) {
        conversationID = 'single_$userID';
      } else if (groupID != null && groupID.isNotEmpty) {
        conversationID = 'group_$groupID';
      }

      final result =
          await OpenIM.iMManager.messageManager.getAdvancedHistoryMessageList(
        conversationID: conversationID,
        count: count,
        startMsg: lastMsg,
      );

      return V2TimValueCallback.success(V2TimMessageListResult(
        isFinished: result.isEnd,
        messageList: result.messageList,
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 获取 C2C 历史消息
  Future<V2TimValueCallback<List<V2TimMessage>>> getC2CHistoryMessageList({
    required String userID,
    required int count,
    V2TimMessage? lastMsg,
  }) async {
    try {
      final result =
          await OpenIM.iMManager.messageManager.getAdvancedHistoryMessageList(
        conversationID: 'single_$userID',
        count: count,
        startMsg: lastMsg,
      );
      return V2TimValueCallback.success(result.messageList ?? []);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 获取群组历史消息
  Future<V2TimValueCallback<List<V2TimMessage>>> getGroupHistoryMessageList({
    required String groupID,
    required int count,
    V2TimMessage? lastMsg,
  }) async {
    try {
      final result =
          await OpenIM.iMManager.messageManager.getAdvancedHistoryMessageList(
        conversationID: 'group_$groupID',
        count: count,
        startMsg: lastMsg,
      );
      return V2TimValueCallback.success(result.messageList ?? []);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 撤回消息
  Future<V2TimCallback> revokeMessage({
    required V2TimMessage message,
  }) async {
    try {
      await OpenIM.iMManager.messageManager.revokeMessage(
        conversationID: message.conversationID ?? '',
        clientMsgID: message.msgID ?? '',
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 修改消息
  Future<V2TimValueCallback<V2TimMessage>> modifyMessage({
    required V2TimMessage message,
  }) async {
    try {
      // TODO: OpenIM 后续迭代 - 实现消息编辑功能
      // 保留接口，等待 OpenIM 后续版本支持或通过撤回+重发实现
      return V2TimValueCallback.success(message);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 删除消息
  Future<V2TimCallback> deleteMessages({
    required List<V2TimMessage> msgList,
  }) async {
    try {
      // OpenIM 只支持单个消息删除，需要循环处理
      for (final msg in msgList) {
        if (msg.conversationID != null && msg.msgID != null) {
          await OpenIM.iMManager.messageManager.deleteMessageFromLocalAndSvr(
            conversationID: msg.conversationID!,
            clientMsgID: msg.msgID!,
          );
        }
      }
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 清空单聊消息
  Future<V2TimCallback> clearC2CHistoryMessage({
    required String userID,
  }) async {
    try {
      await OpenIM.iMManager.conversationManager
          .clearConversationAndDeleteAllMsg(
        conversationID: 'single_$userID',
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 清空群聊消息
  Future<V2TimCallback> clearGroupHistoryMessage({
    required String groupID,
  }) async {
    try {
      await OpenIM.iMManager.conversationManager
          .clearConversationAndDeleteAllMsg(
        conversationID: 'group_$groupID',
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 插入本地消息
  Future<V2TimValueCallback<V2TimMessage>> insertGroupMessageToLocalStorage({
    required V2TimMessage message,
    required String groupID,
    required String sender,
  }) async {
    try {
      final result = await OpenIM.iMManager.messageManager
          .insertSingleMessageToLocalStorage(
        message: message,
        receiverID: '',
        senderID: sender,
      );
      return V2TimValueCallback.success(result);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 插入 C2C 消息到本地
  Future<V2TimValueCallback<V2TimMessage>> insertC2CMessageToLocalStorage({
    required V2TimMessage message,
    required String userID,
    required String sender,
  }) async {
    try {
      final result = await OpenIM.iMManager.messageManager
          .insertSingleMessageToLocalStorage(
        message: message,
        receiverID: userID,
        senderID: sender,
      );
      return V2TimValueCallback.success(result);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 根据 msgID 查找本地消息
  Future<V2TimValueCallback<List<V2TimMessage>>> findMessages({
    required List<String> messageIDList,
  }) async {
    try {
      final messages = await OpenIM.iMManager.messageManager.findMessageList(
        searchParams: [
          SearchParams(
            conversationID: '',
            clientMsgIDList: messageIDList,
          ),
        ],
      );
      return V2TimValueCallback.success(
          messages.searchResultItems?.first.messageList ?? []);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 搜索本地消息
  Future<V2TimValueCallback<V2TimMessageSearchResult>> searchLocalMessages({
    required V2TimMessageSearchParam searchParam,
  }) async {
    try {
      // 使用 OpenIMApiWrapper 来处理搜索参数
      final result = await OpenIMApiWrapper.searchLocalMessages(
        SearchMessagesParams(
          conversationID: searchParam.conversationID,
          keywordList:
              searchParam.keywordList != null ? [searchParam.keywordList!] : [],
          senderUserIDList:
              searchParam.userID != null ? [searchParam.userID!] : [],
          messageTypeList: searchParam.messageTypeList != null
              ? [searchParam.messageTypeList!]
              : [],
          searchTimePosition: searchParam.searchTimePosition ?? 0,
          searchTimePeriod: searchParam.searchTimePeriod ?? 0,
          pageIndex: searchParam.pageIndex ?? 0,
          count: searchParam.pageSize ?? 20,
        ),
      );

      return V2TimValueCallback.success(V2TimMessageSearchResult(
        totalCount: result.totalCount ?? 0,
        messageSearchResultItems: result.searchResultItems
                ?.map((item) => V2TimMessageSearchResultItem(
                      conversationID: item.conversationID,
                      messageCount: item.messageCount ?? 0,
                      messageList: item.messageList,
                    ))
                .toList() ??
            [],
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 发送消息已读回执
  Future<V2TimCallback> sendMessageReadReceipts({
    required List<V2TimMessage> messageList,
  }) async {
    try {
      // OpenIM 支持单条消息已读标记
      if (messageList.isNotEmpty) {
        final conversationID = messageList.first.conversationID ?? '';
        final msgIDs = messageList.map((m) => m.msgID ?? '').toList();

        // 使用 OpenIM 的 MarkMessagesAsReadByMsgID 方法
        await OpenIM.iMManager.messageManager.markMessagesAsReadByMsgID(
          conversationID: conversationID,
          messageIDList: msgIDs,
        );
      }
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 获取消息已读回执
  Future<V2TimValueCallback<List<V2TimMessageReceipt>>> getMessageReadReceipts({
    required List<V2TimMessage> messageList,
  }) async {
    try {
      // TODO: OpenIM 后续迭代 - 获取消息已读/未读人数
      // 暂时返回空列表，等待 OpenIM 后续版本支持
      return V2TimValueCallback.success([]);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 获取群消息已读成员列表
  Future<V2TimValueCallback<V2TimGroupMessageReadMemberList>>
      getGroupMessageReadMemberList({
    required V2TimMessage message,
    required int filter,
    int nextSeq = 0,
    int count = 100,
  }) async {
    try {
      // TODO: OpenIM 后续迭代 - 查看群消息谁已读（已读成员列表）
      // 暂时返回空列表，等待 OpenIM 后续版本支持
      return V2TimValueCallback.success(V2TimGroupMessageReadMemberList(
        nextSeq: 0,
        isFinished: true,
        memberInfoList: [],
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 设置消息扩展
  Future<V2TimValueCallback<List<V2TimMessageExtensionResult>>>
      setMessageExtensions({
    required V2TimMessage message,
    required List<V2TimMessageExtensionInfo> extensions,
  }) async {
    try {
      // 使用本地存储实现消息扩展
      // 将扩展数据存储在消息的 ex 字段中
      final results = <V2TimMessageExtensionResult>[];

      // 获取当前扩展数据
      Map<String, dynamic> exData = {};
      if (message.ex != null && message.ex!.isNotEmpty) {
        try {
          exData = Map<String, dynamic>.from(jsonDecode(message.ex!) as Map);
        } catch (e) {
          // 忽略解析错误
        }
      }

      // 确保有 extensions 字段
      if (!exData.containsKey('extensions')) {
        exData['extensions'] = {};
      }
      final extensionsMap = exData['extensions'] as Map<String, dynamic>;

      // 设置新的扩展
      for (var ext in extensions) {
        if (ext.extensionKey != null && ext.extensionValue != null) {
          extensionsMap[ext.extensionKey!] = ext.extensionValue!;
          results.add(V2TimMessageExtensionResult(
            resultCode: 0,
            resultInfo: 'success',
            extension: ext,
          ));
        }
      }

      // 更新消息的 ex 字段
      message.ex = jsonEncode(exData);

      // TODO: 后续考虑持久化到本地数据库以支持消息重新加载

      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 获取消息扩展
  Future<V2TimValueCallback<List<V2TimMessageExtensionInfo>>>
      getMessageExtensions({
    required V2TimMessage message,
  }) async {
    try {
      // 从消息的 ex 字段获取扩展数据
      final extensions = <V2TimMessageExtensionInfo>[];

      if (message.ex != null && message.ex!.isNotEmpty) {
        try {
          final exData =
              Map<String, dynamic>.from(jsonDecode(message.ex!) as Map);
          if (exData.containsKey('extensions')) {
            final extensionsMap = exData['extensions'] as Map<String, dynamic>;
            extensionsMap.forEach((key, value) {
              extensions.add(V2TimMessageExtensionInfo(
                extensionKey: key,
                extensionValue: value.toString(),
              ));
            });
          }
        } catch (e) {
          // 忽略解析错误
        }
      }

      return V2TimValueCallback.success(extensions);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 删除消息扩展
  Future<V2TimValueCallback<List<V2TimMessageExtensionResult>>>
      deleteMessageExtensions({
    required V2TimMessage message,
    required List<String> keys,
  }) async {
    try {
      // 从消息的 ex 字段删除指定扩展
      final results = <V2TimMessageExtensionResult>[];

      if (message.ex != null && message.ex!.isNotEmpty) {
        try {
          final exData =
              Map<String, dynamic>.from(jsonDecode(message.ex!) as Map);
          if (exData.containsKey('extensions')) {
            final extensionsMap = exData['extensions'] as Map<String, dynamic>;

            for (var key in keys) {
              if (extensionsMap.containsKey(key)) {
                extensionsMap.remove(key);
                results.add(V2TimMessageExtensionResult(
                  resultCode: 0,
                  resultInfo: 'success',
                  extension: V2TimMessageExtensionInfo(extensionKey: key),
                ));
              } else {
                results.add(V2TimMessageExtensionResult(
                  resultCode: -1,
                  resultInfo: 'key not found',
                  extension: V2TimMessageExtensionInfo(extensionKey: key),
                ));
              }
            }

            // 更新消息的 ex 字段
            message.ex = jsonEncode(exData);
          }
        } catch (e) {
          // 忽略解析错误
        }
      }

      // TODO: 后续考虑持久化到本地数据库

      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 添加消息反应
  Future<V2TimCallback> addMessageReaction({
    required V2TimMessage message,
    required String reactionID,
  }) async {
    try {
      // TODO: OpenIM 后续迭代 - 实现消息反应（表情回应）功能
      // 保留接口，等待 OpenIM 后续版本支持或通过自定义消息实现
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 删除消息反应
  Future<V2TimCallback> removeMessageReaction({
    required V2TimMessage message,
    required String reactionID,
  }) async {
    try {
      // TODO: OpenIM 后续迭代 - 实现删除消息反应功能
      // 保留接口，等待 OpenIM 后续版本支持或通过自定义消息实现
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }

  /// 获取消息反应列表
  Future<V2TimValueCallback<List<V2TimMessageReactionResult>>>
      getMessageReactions({
    required List<V2TimMessage> messageList,
    int maxUserCountPerReaction = 10,
  }) async {
    try {
      // TODO: OpenIM 后续迭代 - 实现获取消息反应列表功能
      // 保留接口，等待 OpenIM 后续版本支持或通过自定义消息实现
      return V2TimValueCallback.success([]);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 获取消息反应用户列表
  Future<V2TimValueCallback<V2TimMessageReactionUserResult>>
      getAllUserListOfMessageReaction({
    required V2TimMessage message,
    required String reactionID,
    int nextSeq = 0,
    int count = 100,
  }) async {
    try {
      // TODO: OpenIM 后续迭代 - 实现获取消息反应用户列表功能
      // 保留接口，等待 OpenIM 后续版本支持或通过自定义消息实现
      return V2TimValueCallback.success(V2TimMessageReactionUserResult(
        nextSeq: 0,
        isFinished: true,
        userInfoList: [],
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  /// 翻译文本
  Future<V2TimValueCallback<Map<String, String>>> translateText({
    required List<String> sourceTextList,
    String? sourceLanguage,
    required String targetLanguage,
  }) async {
    try {
      // TODO: 实现文本翻译
      return V2TimValueCallback.success({});
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }

  // ============ 工具方法 ============

  /// 转换离线推送信息
  OfflinePushInfo? _convertOfflinePushInfo(V2TimOfflinePushInfo? info) {
    if (info == null) return null;
    return OfflinePushInfo(
      title: info.title,
      desc: info.desc,
      iOSBadgeCount: true,
      iOSPushSound: info.iOSSound,
      ex: info.ext,
    );
  }
}

// ============ 辅助类 ============

/// V2Tim 离线推送信息
class V2TimOfflinePushInfo {
  String? title;
  String? desc;
  String? ext;
  bool? disablePush;
  String? iOSSound;
  int? iOSBadgeCount;
  bool? ignoreIOSBadge;
  String? androidOPPOChannelID;
  String? androidSound;
  int? androidVIVOClassification;
  String? androidVIVOCategory;
  String? androidFCMChannelID;
  String? androidXiaoMiChannelID;
  String? androidHuaWeiCategory;

  V2TimOfflinePushInfo({
    this.title,
    this.desc,
    this.ext,
    this.disablePush,
    this.iOSSound,
    this.iOSBadgeCount,
    this.ignoreIOSBadge,
    this.androidOPPOChannelID,
    this.androidSound,
    this.androidVIVOClassification,
    this.androidVIVOCategory,
    this.androidFCMChannelID,
    this.androidXiaoMiChannelID,
    this.androidHuaWeiCategory,
  });
}

/// V2Tim 消息搜索结果
class V2TimMessageSearchResult {
  int? totalCount;
  List<V2TimMessageSearchResultItem>? messageSearchResultItems;

  V2TimMessageSearchResult({
    this.totalCount,
    this.messageSearchResultItems,
  });
}

/// V2Tim 消息搜索结果项
class V2TimMessageSearchResultItem {
  String? conversationID;
  int? messageCount;
  List<V2TimMessage>? messageList;

  V2TimMessageSearchResultItem({
    this.conversationID,
    this.messageCount,
    this.messageList,
  });
}

/// V2Tim 群消息已读成员列表
class V2TimGroupMessageReadMemberList {
  int? nextSeq;
  bool? isFinished;
  List<V2TimGroupMemberInfo>? memberInfoList;

  V2TimGroupMessageReadMemberList({
    this.nextSeq,
    this.isFinished,
    this.memberInfoList,
  });
}

/// V2Tim 消息扩展
class V2TimMessageExtensionInfo {
  String? extensionKey;
  String? extensionValue;

  V2TimMessageExtensionInfo({
    this.extensionKey,
    this.extensionValue,
  });
}

/// V2Tim 消息扩展结果
class V2TimMessageExtensionResult {
  int? resultCode;
  String? resultInfo;
  V2TimMessageExtensionInfo? extension;

  V2TimMessageExtensionResult({
    this.resultCode,
    this.resultInfo,
    this.extension,
  });
}

/// V2Tim 消息反应结果
class V2TimMessageReactionResult {
  V2TimMessage? message;
  List<V2TimMessageReaction>? reactionList;

  V2TimMessageReactionResult({
    this.message,
    this.reactionList,
  });
}

/// V2Tim 消息反应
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

/// V2Tim 消息反应用户结果
class V2TimMessageReactionUserResult {
  int? nextSeq;
  bool? isFinished;
  List<V2TimUserInfo>? userInfoList;

  V2TimMessageReactionUserResult({
    this.nextSeq,
    this.isFinished,
    this.userInfoList,
  });
}
