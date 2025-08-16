# OpenIM SDK iOS API 接口文档

## 概述

OpenIM SDK iOS 是一个即时通讯 SDK，为 iOS 应用提供完整的即时通讯功能。本文档详细介绍了 SDK 的所有公开接口。

版本：3.8.3-3

## 架构说明

SDK 采用 Go 语言编写核心逻辑，通过 gobind 工具生成 Objective-C 接口供 iOS 应用调用。主要包含以下几个部分：

1. **OpenIMCore.h** - 主入口头文件，包含所有其他头文件
2. **Open_im_sdk.objc.h** - SDK 主要功能接口
3. **Open_im_sdk_callback.objc.h** - 回调接口定义
4. **Universe.objc.h** - 通用错误处理
5. **ref.h** - 引用计数管理

## 核心类

### Open_im_sdkLoginMgr

SDK 的核心管理类，负责用户登录、消息管理、好友管理、群组管理等所有功能。

#### 属性

```objc
@property(strong, readonly) _Nonnull id _ref;  // 内部引用
```

#### 获取监听器

```objc
// 获取高级消息监听器
- (id<Open_im_sdk_callbackOnAdvancedMsgListener> _Nullable)advancedMsgListener;

// 获取批量消息监听器
- (id<Open_im_sdk_callbackOnBatchMsgListener> _Nullable)batchMsgListener;

// 获取自定义业务监听器
- (id<Open_im_sdk_callbackOnCustomBusinessListener> _Nullable)businessListener;

// 获取会话监听器
- (id<Open_im_sdk_callbackOnConversationListener> _Nullable)conversationListener;

// 获取好友关系监听器
- (id<Open_im_sdk_callbackOnFriendshipListener> _Nullable)friendshipListener;

// 获取群组监听器
- (id<Open_im_sdk_callbackOnGroupListener> _Nullable)groupListener;

// 获取消息键值信息监听器
- (id<Open_im_sdk_callbackOnMessageKvInfoListener> _Nullable)msgKvListener;

// 获取信令监听器
- (id<Open_im_sdk_callbackOnSignalingListener> _Nullable)signalingListener;

// 获取用户监听器
- (id<Open_im_sdk_callbackOnUserListener> _Nullable)userListener;
```

#### 设置监听器

```objc
// 设置高级消息监听器
- (void)setAdvancedMsgListener:(id<Open_im_sdk_callbackOnAdvancedMsgListener> _Nullable)advancedMsgListener;

// 设置批量消息监听器
- (void)setBatchMsgListener:(id<Open_im_sdk_callbackOnBatchMsgListener> _Nullable)batchMsgListener;

// 设置会话监听器
- (void)setConversationListener:(id<Open_im_sdk_callbackOnConversationListener> _Nullable)conversationListener;

// 设置自定义业务监听器
- (void)setCustomBusinessListener:(id<Open_im_sdk_callbackOnCustomBusinessListener> _Nullable)listener;

// 设置好友关系监听器
- (void)setFriendshipListener:(id<Open_im_sdk_callbackOnFriendshipListener> _Nullable)friendshipListener;

// 设置群组监听器
- (void)setGroupListener:(id<Open_im_sdk_callbackOnGroupListener> _Nullable)groupListener;

// 设置消息键值信息监听器
- (void)setMessageKvInfoListener:(id<Open_im_sdk_callbackOnMessageKvInfoListener> _Nullable)messageKvInfoListener;

// 设置用户监听器
- (void)setUserListener:(id<Open_im_sdk_callbackOnUserListener> _Nullable)userListener;
```

#### 其他方法

```objc
// 退出登录，清理资源
- (void)exit;

// 获取登录用户ID
- (NSString* _Nonnull)getLoginUserID;

// 获取用户Token
- (NSString* _Nonnull)getToken;

// 反初始化SDK
- (void)unInitSDK;
```

### Open_im_sdk

SDK 静态管理类。

#### 属性

```objc
// 未实现错误
+ (NSError* _Nullable) errNotImplemented;
+ (void) setErrNotImplemented:(NSError* _Nullable)v;

// SDK用户实例
+ (Open_im_sdkLoginMgr* _Nullable) userForSDK;
+ (void) setUserForSDK:(Open_im_sdkLoginMgr* _Nullable)v;
```

## 全局函数

### SDK 初始化与登录

```objc
// 初始化SDK
// listener: 连接状态监听器
// operationID: 操作ID，用于追踪
// config: 配置信息JSON字符串
FOUNDATION_EXPORT BOOL Open_im_sdkInitSDK(id<Open_im_sdk_callbackOnConnListener> _Nullable listener, 
                                         NSString* _Nullable operationID, 
                                         NSString* _Nullable config);

// 用户登录
// callback: 操作回调
// operationID: 操作ID
// userID: 用户ID
// token: 用户令牌
FOUNDATION_EXPORT void Open_im_sdkLogin(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                       NSString* _Nullable operationID, 
                                       NSString* _Nullable userID, 
                                       NSString* _Nullable token);

// 用户登出
FOUNDATION_EXPORT void Open_im_sdkLogout(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                        NSString* _Nullable operationID);

// 反初始化SDK
FOUNDATION_EXPORT void Open_im_sdkUnInitSDK(NSString* _Nullable operationID);

// 创建新的登录管理器实例
FOUNDATION_EXPORT Open_im_sdkLoginMgr* _Nullable Open_im_sdkNewLoginMgr(void);

// 获取登录状态
FOUNDATION_EXPORT long Open_im_sdkGetLoginStatus(NSString* _Nullable operationID);

// 获取当前登录用户ID
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkGetLoginUserID(void);

// 获取SDK版本号
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkGetSdkVersion(void);
```

### 用户信息管理

```objc
// 获取自己的用户信息
FOUNDATION_EXPORT void Open_im_sdkGetSelfUserInfo(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                 NSString* _Nullable operationID);

// 设置自己的用户信息
FOUNDATION_EXPORT void Open_im_sdkSetSelfInfo(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                              NSString* _Nullable operationID, 
                                              NSString* _Nullable userInfo);

// 获取指定用户信息
// userIDs: 用户ID列表JSON数组
FOUNDATION_EXPORT void Open_im_sdkGetUsersInfo(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                               NSString* _Nullable operationID, 
                                               NSString* _Nullable userIDs);

// 获取用户在线状态
FOUNDATION_EXPORT void Open_im_sdkGetUserStatus(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                               NSString* _Nullable operationID, 
                                               NSString* _Nullable userIDs);

// 订阅用户在线状态
FOUNDATION_EXPORT void Open_im_sdkSubscribeUsersStatus(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                      NSString* _Nullable operationID, 
                                                      NSString* _Nullable userIDs);

// 取消订阅用户在线状态
FOUNDATION_EXPORT void Open_im_sdkUnsubscribeUsersStatus(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                        NSString* _Nullable operationID, 
                                                        NSString* _Nullable userIDs);

// 获取已订阅用户的在线状态
FOUNDATION_EXPORT void Open_im_sdkGetSubscribeUsersStatus(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                         NSString* _Nullable operationID);
```

### 消息创建

```objc
// 创建文本消息
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateTextMessage(NSString* _Nullable operationID, 
                                                                 NSString* _Nullable text);

// 创建@消息
// text: 消息文本
// atUserList: @用户ID列表JSON数组
// atUsersInfo: @用户信息JSON数组
// message: 引用的消息（可选）
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateTextAtMessage(NSString* _Nullable operationID, 
                                                                   NSString* _Nullable text, 
                                                                   NSString* _Nullable atUserList, 
                                                                   NSString* _Nullable atUsersInfo, 
                                                                   NSString* _Nullable message);

// 创建高级文本消息（支持消息实体）
// messageEntityList: 消息实体列表JSON数组
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateAdvancedTextMessage(NSString* _Nullable operationID, 
                                                                         NSString* _Nullable text, 
                                                                         NSString* _Nullable messageEntityList);

// 创建图片消息
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateImageMessage(NSString* _Nullable operationID, 
                                                                  NSString* _Nullable imagePath);

// 创建图片消息（从完整路径）
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateImageMessageFromFullPath(NSString* _Nullable operationID, 
                                                                              NSString* _Nullable imageFullPath);

// 创建图片消息（通过URL）
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateImageMessageByURL(NSString* _Nullable operationID, 
                                                                       NSString* _Nullable sourcePath, 
                                                                       NSString* _Nullable sourcePicture, 
                                                                       NSString* _Nullable bigPicture, 
                                                                       NSString* _Nullable snapshotPicture);

// 创建音频消息
// duration: 音频时长（毫秒）
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateSoundMessage(NSString* _Nullable operationID, 
                                                                  NSString* _Nullable soundPath, 
                                                                  int64_t duration);

// 创建音频消息（从完整路径）
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateSoundMessageFromFullPath(NSString* _Nullable operationID, 
                                                                              NSString* _Nullable soundPath, 
                                                                              int64_t duration);

// 创建音频消息（通过URL）
// soundBaseInfo: 音频基本信息JSON对象
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateSoundMessageByURL(NSString* _Nullable operationID, 
                                                                       NSString* _Nullable soundBaseInfo);

// 创建视频消息
// videoType: 视频类型
// duration: 视频时长（秒）
// snapshotPath: 视频缩略图路径
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateVideoMessage(NSString* _Nullable operationID, 
                                                                  NSString* _Nullable videoPath, 
                                                                  NSString* _Nullable videoType, 
                                                                  int64_t duration, 
                                                                  NSString* _Nullable snapshotPath);

// 创建视频消息（从完整路径）
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateVideoMessageFromFullPath(NSString* _Nullable operationID, 
                                                                              NSString* _Nullable videoFullPath, 
                                                                              NSString* _Nullable videoType, 
                                                                              int64_t duration, 
                                                                              NSString* _Nullable snapshotFullPath);

// 创建视频消息（通过URL）
// videoBaseInfo: 视频基本信息JSON对象
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateVideoMessageByURL(NSString* _Nullable operationID, 
                                                                       NSString* _Nullable videoBaseInfo);

// 创建文件消息
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateFileMessage(NSString* _Nullable operationID, 
                                                                 NSString* _Nullable filePath, 
                                                                 NSString* _Nullable fileName);

// 创建文件消息（从完整路径）
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateFileMessageFromFullPath(NSString* _Nullable operationID, 
                                                                             NSString* _Nullable fileFullPath, 
                                                                             NSString* _Nullable fileName);

// 创建文件消息（通过URL）
// fileBaseInfo: 文件基本信息JSON对象
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateFileMessageByURL(NSString* _Nullable operationID, 
                                                                      NSString* _Nullable fileBaseInfo);

// 创建位置消息
// longitude: 经度
// latitude: 纬度
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateLocationMessage(NSString* _Nullable operationID, 
                                                                     NSString* _Nullable description, 
                                                                     double longitude, 
                                                                     double latitude);

// 创建引用消息
// message: 被引用的消息JSON对象
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateQuoteMessage(NSString* _Nullable operationID, 
                                                                  NSString* _Nullable text, 
                                                                  NSString* _Nullable message);

// 创建高级引用消息
// messageEntityList: 消息实体列表JSON数组
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateAdvancedQuoteMessage(NSString* _Nullable operationID, 
                                                                          NSString* _Nullable text, 
                                                                          NSString* _Nullable message, 
                                                                          NSString* _Nullable messageEntityList);

// 创建合并消息
// messageList: 消息列表JSON数组
// summaryList: 摘要列表JSON数组
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateMergerMessage(NSString* _Nullable operationID, 
                                                                   NSString* _Nullable messageList, 
                                                                   NSString* _Nullable title, 
                                                                   NSString* _Nullable summaryList);

// 创建转发消息
// m: 要转发的消息JSON对象
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateForwardMessage(NSString* _Nullable operationID, 
                                                                    NSString* _Nullable m);

// 创建名片消息
// cardInfo: 名片信息JSON对象
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateCardMessage(NSString* _Nullable operationID, 
                                                                 NSString* _Nullable cardInfo);

// 创建表情消息
// index: 表情索引
// data: 表情数据
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateFaceMessage(NSString* _Nullable operationID, 
                                                                 long index, 
                                                                 NSString* _Nullable data);

// 创建自定义消息
// data: 自定义数据
// extension: 扩展信息
// description: 描述信息
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkCreateCustomMessage(NSString* _Nullable operationID, 
                                                                   NSString* _Nullable data, 
                                                                   NSString* _Nullable extension, 
                                                                   NSString* _Nullable description);
```

### 消息发送与管理

```objc
// 发送消息
// callback: 发送回调
// message: 消息JSON对象
// recvID: 接收者ID（单聊）
// groupID: 群组ID（群聊）
// offlinePushInfo: 离线推送信息JSON对象
// isOnlineOnly: 是否仅在线发送
FOUNDATION_EXPORT void Open_im_sdkSendMessage(id<Open_im_sdk_callbackSendMsgCallBack> _Nullable callback, 
                                             NSString* _Nullable operationID, 
                                             NSString* _Nullable message, 
                                             NSString* _Nullable recvID, 
                                             NSString* _Nullable groupID, 
                                             NSString* _Nullable offlinePushInfo, 
                                             BOOL isOnlineOnly);

// 发送消息（不使用OSS）
FOUNDATION_EXPORT void Open_im_sdkSendMessageNotOss(id<Open_im_sdk_callbackSendMsgCallBack> _Nullable callback, 
                                                   NSString* _Nullable operationID, 
                                                   NSString* _Nullable message, 
                                                   NSString* _Nullable recvID, 
                                                   NSString* _Nullable groupID, 
                                                   NSString* _Nullable offlinePushInfo, 
                                                   BOOL isOnlineOnly);

// 撤回消息
// conversationID: 会话ID
// clientMsgID: 客户端消息ID
FOUNDATION_EXPORT void Open_im_sdkRevokeMessage(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                               NSString* _Nullable operationID, 
                                               NSString* _Nullable conversationID, 
                                               NSString* _Nullable clientMsgID);

// 删除消息（本地和服务器）
FOUNDATION_EXPORT void Open_im_sdkDeleteMessage(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                               NSString* _Nullable operationID, 
                                               NSString* _Nullable conversationID, 
                                               NSString* _Nullable clientMsgID);

// 删除消息（仅本地）
FOUNDATION_EXPORT void Open_im_sdkDeleteMessageFromLocalStorage(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                               NSString* _Nullable operationID, 
                                                               NSString* _Nullable conversationID, 
                                                               NSString* _Nullable clientMsgID);

// 删除所有本地消息
FOUNDATION_EXPORT void Open_im_sdkDeleteAllMsgFromLocal(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                       NSString* _Nullable operationID);

// 删除所有本地和服务器消息
FOUNDATION_EXPORT void Open_im_sdkDeleteAllMsgFromLocalAndSvr(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                             NSString* _Nullable operationID);

// 插入单聊消息到本地存储
FOUNDATION_EXPORT void Open_im_sdkInsertSingleMessageToLocalStorage(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                                   NSString* _Nullable operationID, 
                                                                   NSString* _Nullable message, 
                                                                   NSString* _Nullable recvID, 
                                                                   NSString* _Nullable sendID);

// 插入群聊消息到本地存储
FOUNDATION_EXPORT void Open_im_sdkInsertGroupMessageToLocalStorage(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                                  NSString* _Nullable operationID, 
                                                                  NSString* _Nullable message, 
                                                                  NSString* _Nullable groupID, 
                                                                  NSString* _Nullable sendID);

// 设置消息本地扩展信息
FOUNDATION_EXPORT void Open_im_sdkSetMessageLocalEx(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                   NSString* _Nullable operationID, 
                                                   NSString* _Nullable conversationID, 
                                                   NSString* _Nullable clientMsgID, 
                                                   NSString* _Nullable localEx);

// 搜索本地消息
// searchParam: 搜索参数JSON对象
FOUNDATION_EXPORT void Open_im_sdkSearchLocalMessages(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                     NSString* _Nullable operationID, 
                                                     NSString* _Nullable searchParam);

// 查找消息列表
// findMessageOptions: 查找选项JSON对象
FOUNDATION_EXPORT void Open_im_sdkFindMessageList(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                 NSString* _Nullable operationID, 
                                                 NSString* _Nullable findMessageOptions);

// 获取高级历史消息列表
// getMessageOptions: 获取选项JSON对象
FOUNDATION_EXPORT void Open_im_sdkGetAdvancedHistoryMessageList(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                               NSString* _Nullable operationID, 
                                                               NSString* _Nullable getMessageOptions);

// 获取高级历史消息列表（倒序）
FOUNDATION_EXPORT void Open_im_sdkGetAdvancedHistoryMessageListReverse(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                                      NSString* _Nullable operationID, 
                                                                      NSString* _Nullable getMessageOptions);

// 发送输入状态
// msgTip: 输入提示信息
FOUNDATION_EXPORT void Open_im_sdkTypingStatusUpdate(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                    NSString* _Nullable operationID, 
                                                    NSString* _Nullable recvID, 
                                                    NSString* _Nullable msgTip);

// 标记C2C消息已读
// clientMsgIDs: 消息ID列表JSON数组
FOUNDATION_EXPORT void Open_im_sdkMarkMessagesAsReadByMsgID(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                           NSString* _Nullable operationID, 
                                                           NSString* _Nullable conversationID, 
                                                           NSString* _Nullable clientMsgIDs);
```

### 会话管理

```objc
// 获取所有会话列表
FOUNDATION_EXPORT void Open_im_sdkGetAllConversationList(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                        NSString* _Nullable operationID);

// 分页获取会话列表
// offset: 偏移量
// count: 数量
FOUNDATION_EXPORT void Open_im_sdkGetConversationListSplit(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                          NSString* _Nullable operationID, 
                                                          long offset, 
                                                          long count);

// 获取单个会话
// sessionType: 会话类型
// sourceID: 来源ID
FOUNDATION_EXPORT void Open_im_sdkGetOneConversation(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                    NSString* _Nullable operationID, 
                                                    int32_t sessionType, 
                                                    NSString* _Nullable sourceID);

// 获取多个会话
// conversationIDList: 会话ID列表JSON数组
FOUNDATION_EXPORT void Open_im_sdkGetMultipleConversation(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                         NSString* _Nullable operationID, 
                                                         NSString* _Nullable conversationIDList);

// 根据会话类型获取会话ID
// sourceID: 来源ID
// sessionType: 会话类型
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkGetConversationIDBySessionType(NSString* _Nullable operationID, 
                                                                              NSString* _Nullable sourceID, 
                                                                              long sessionType);

// 设置会话信息
// req: 设置请求JSON对象
FOUNDATION_EXPORT void Open_im_sdkSetConversation(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                 NSString* _Nullable operationID, 
                                                 NSString* _Nullable conversationID, 
                                                 NSString* _Nullable req);

// 设置会话草稿
FOUNDATION_EXPORT void Open_im_sdkSetConversationDraft(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                      NSString* _Nullable operationID, 
                                                      NSString* _Nullable conversationID, 
                                                      NSString* _Nullable draftText);

// 标记会话消息已读
FOUNDATION_EXPORT void Open_im_sdkMarkConversationMessageAsRead(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                               NSString* _Nullable operationID, 
                                                               NSString* _Nullable conversationID);

// 标记所有会话消息已读
FOUNDATION_EXPORT void Open_im_sdkMarkAllConversationMessageAsRead(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                                  NSString* _Nullable operationID);

// 获取总未读消息数
FOUNDATION_EXPORT void Open_im_sdkGetTotalUnreadMsgCount(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                        NSString* _Nullable operationID);

// 隐藏会话
FOUNDATION_EXPORT void Open_im_sdkHideConversation(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                  NSString* _Nullable operationID, 
                                                  NSString* _Nullable conversationID);

// 隐藏所有会话
FOUNDATION_EXPORT void Open_im_sdkHideAllConversations(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                      NSString* _Nullable operationID);

// 清空会话并删除所有消息
FOUNDATION_EXPORT void Open_im_sdkClearConversationAndDeleteAllMsg(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                                  NSString* _Nullable operationID, 
                                                                  NSString* _Nullable conversationID);

// 删除会话并删除所有消息
FOUNDATION_EXPORT void Open_im_sdkDeleteConversationAndDeleteAllMsg(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                                   NSString* _Nullable operationID, 
                                                                   NSString* _Nullable conversationID);

// 搜索会话
// searchParam: 搜索参数JSON对象
FOUNDATION_EXPORT void Open_im_sdkSearchConversation(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                    NSString* _Nullable operationID, 
                                                    NSString* _Nullable searchParam);

// 改变输入状态
// focus: 是否正在输入
FOUNDATION_EXPORT void Open_im_sdkChangeInputStates(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                   NSString* _Nullable operationID, 
                                                   NSString* _Nullable conversationID, 
                                                   BOOL focus);

// 获取输入状态
FOUNDATION_EXPORT void Open_im_sdkGetInputStates(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                NSString* _Nullable operationID, 
                                                NSString* _Nullable conversationID, 
                                                NSString* _Nullable userID);
```

### 好友管理

```objc
// 添加好友
// userIDReqMsg: 好友请求信息JSON对象
FOUNDATION_EXPORT void Open_im_sdkAddFriend(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                           NSString* _Nullable operationID, 
                                           NSString* _Nullable userIDReqMsg);

// 删除好友
FOUNDATION_EXPORT void Open_im_sdkDeleteFriend(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                              NSString* _Nullable operationID, 
                                              NSString* _Nullable friendUserID);

// 获取好友列表
// filterBlack: 是否过滤黑名单
FOUNDATION_EXPORT void Open_im_sdkGetFriendList(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                               NSString* _Nullable operationID, 
                                               BOOL filterBlack);

// 分页获取好友列表
FOUNDATION_EXPORT void Open_im_sdkGetFriendListPage(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                   NSString* _Nullable operationID, 
                                                   int32_t offset, 
                                                   int32_t count, 
                                                   BOOL filterBlack);

// 获取指定好友信息
// userIDList: 用户ID列表JSON数组
FOUNDATION_EXPORT void Open_im_sdkGetSpecifiedFriendsInfo(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                         NSString* _Nullable operationID, 
                                                         NSString* _Nullable userIDList, 
                                                         BOOL filterBlack);

// 检查好友关系
FOUNDATION_EXPORT void Open_im_sdkCheckFriend(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                             NSString* _Nullable operationID, 
                                             NSString* _Nullable userIDList);

// 搜索好友
// searchParam: 搜索参数JSON对象
FOUNDATION_EXPORT void Open_im_sdkSearchFriends(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                               NSString* _Nullable operationID, 
                                               NSString* _Nullable searchParam);

// 更新好友信息
// req: 更新请求JSON对象
FOUNDATION_EXPORT void Open_im_sdkUpdateFriends(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                               NSString* _Nullable operationID, 
                                               NSString* _Nullable req);

// 接受好友申请
// userIDHandleMsg: 处理信息JSON对象
FOUNDATION_EXPORT void Open_im_sdkAcceptFriendApplication(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                         NSString* _Nullable operationID, 
                                                         NSString* _Nullable userIDHandleMsg);

// 拒绝好友申请
FOUNDATION_EXPORT void Open_im_sdkRefuseFriendApplication(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                         NSString* _Nullable operationID, 
                                                         NSString* _Nullable userIDHandleMsg);

// 获取收到的好友申请列表
FOUNDATION_EXPORT void Open_im_sdkGetFriendApplicationListAsRecipient(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                                     NSString* _Nullable operationID);

// 获取发出的好友申请列表
FOUNDATION_EXPORT void Open_im_sdkGetFriendApplicationListAsApplicant(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                                     NSString* _Nullable operationID);

// 添加黑名单
// ex: 扩展信息
FOUNDATION_EXPORT void Open_im_sdkAddBlack(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                          NSString* _Nullable operationID, 
                                          NSString* _Nullable blackUserID, 
                                          NSString* _Nullable ex);

// 移除黑名单
FOUNDATION_EXPORT void Open_im_sdkRemoveBlack(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                             NSString* _Nullable operationID, 
                                             NSString* _Nullable removeUserID);

// 获取黑名单列表
FOUNDATION_EXPORT void Open_im_sdkGetBlackList(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                              NSString* _Nullable operationID);
```

### 群组管理

```objc
// 创建群组
// groupReqInfo: 群组请求信息JSON对象
FOUNDATION_EXPORT void Open_im_sdkCreateGroup(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                             NSString* _Nullable operationID, 
                                             NSString* _Nullable groupReqInfo);

// 加入群组
// reqMsg: 申请消息
// joinSource: 加入来源
// ex: 扩展信息
FOUNDATION_EXPORT void Open_im_sdkJoinGroup(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                           NSString* _Nullable operationID, 
                                           NSString* _Nullable groupID, 
                                           NSString* _Nullable reqMsg, 
                                           int32_t joinSource, 
                                           NSString* _Nullable ex);

// 退出群组
FOUNDATION_EXPORT void Open_im_sdkQuitGroup(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                           NSString* _Nullable operationID, 
                                           NSString* _Nullable groupID);

// 解散群组
FOUNDATION_EXPORT void Open_im_sdkDismissGroup(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                              NSString* _Nullable operationID, 
                                              NSString* _Nullable groupID);

// 转让群主
FOUNDATION_EXPORT void Open_im_sdkTransferGroupOwner(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                    NSString* _Nullable operationID, 
                                                    NSString* _Nullable groupID, 
                                                    NSString* _Nullable newOwnerUserID);

// 获取已加入的群组列表
FOUNDATION_EXPORT void Open_im_sdkGetJoinedGroupList(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                    NSString* _Nullable operationID);

// 分页获取已加入的群组列表
FOUNDATION_EXPORT void Open_im_sdkGetJoinedGroupListPage(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                        NSString* _Nullable operationID, 
                                                        int32_t offset, 
                                                        int32_t count);

// 获取指定群组信息
// groupIDList: 群组ID列表JSON数组
FOUNDATION_EXPORT void Open_im_sdkGetSpecifiedGroupsInfo(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                        NSString* _Nullable operationID, 
                                                        NSString* _Nullable groupIDList);

// 搜索群组
// searchParam: 搜索参数JSON对象
FOUNDATION_EXPORT void Open_im_sdkSearchGroups(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                              NSString* _Nullable operationID, 
                                              NSString* _Nullable searchParam);

// 设置群组信息
// groupInfo: 群组信息JSON对象
FOUNDATION_EXPORT void Open_im_sdkSetGroupInfo(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                              NSString* _Nullable operationID, 
                                              NSString* _Nullable groupInfo);

// 获取群成员列表
// filter: 过滤类型
FOUNDATION_EXPORT void Open_im_sdkGetGroupMemberList(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                    NSString* _Nullable operationID, 
                                                    NSString* _Nullable groupID, 
                                                    int32_t filter, 
                                                    int32_t offset, 
                                                    int32_t count);

// 按加入时间过滤获取群成员列表
// joinTimeBegin: 开始时间
// joinTimeEnd: 结束时间
// filterUserIDList: 过滤用户ID列表JSON数组
FOUNDATION_EXPORT void Open_im_sdkGetGroupMemberListByJoinTimeFilter(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                                    NSString* _Nullable operationID, 
                                                                    NSString* _Nullable groupID, 
                                                                    int32_t offset, 
                                                                    int32_t count, 
                                                                    int64_t joinTimeBegin, 
                                                                    int64_t joinTimeEnd, 
                                                                    NSString* _Nullable filterUserIDList);

// 获取指定群成员信息
// userIDList: 用户ID列表JSON数组
FOUNDATION_EXPORT void Open_im_sdkGetSpecifiedGroupMembersInfo(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                              NSString* _Nullable operationID, 
                                                              NSString* _Nullable groupID, 
                                                              NSString* _Nullable userIDList);

// 获取群主和管理员
FOUNDATION_EXPORT void Open_im_sdkGetGroupMemberOwnerAndAdmin(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                             NSString* _Nullable operationID, 
                                                             NSString* _Nullable groupID);

// 搜索群成员
// searchParam: 搜索参数JSON对象
FOUNDATION_EXPORT void Open_im_sdkSearchGroupMembers(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                    NSString* _Nullable operationID, 
                                                    NSString* _Nullable searchParam);

// 设置群成员信息
// groupMemberInfo: 群成员信息JSON对象
FOUNDATION_EXPORT void Open_im_sdkSetGroupMemberInfo(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                    NSString* _Nullable operationID, 
                                                    NSString* _Nullable groupMemberInfo);

// 邀请用户加入群组
// userIDList: 用户ID列表JSON数组
FOUNDATION_EXPORT void Open_im_sdkInviteUserToGroup(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                   NSString* _Nullable operationID, 
                                                   NSString* _Nullable groupID, 
                                                   NSString* _Nullable reason, 
                                                   NSString* _Nullable userIDList);

// 踢出群成员
// userIDList: 用户ID列表JSON数组
FOUNDATION_EXPORT void Open_im_sdkKickGroupMember(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                 NSString* _Nullable operationID, 
                                                 NSString* _Nullable groupID, 
                                                 NSString* _Nullable reason, 
                                                 NSString* _Nullable userIDList);

// 接受群组申请
FOUNDATION_EXPORT void Open_im_sdkAcceptGroupApplication(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                        NSString* _Nullable operationID, 
                                                        NSString* _Nullable groupID, 
                                                        NSString* _Nullable fromUserID, 
                                                        NSString* _Nullable handleMsg);

// 拒绝群组申请
FOUNDATION_EXPORT void Open_im_sdkRefuseGroupApplication(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                        NSString* _Nullable operationID, 
                                                        NSString* _Nullable groupID, 
                                                        NSString* _Nullable fromUserID, 
                                                        NSString* _Nullable handleMsg);

// 获取收到的群组申请列表
FOUNDATION_EXPORT void Open_im_sdkGetGroupApplicationListAsRecipient(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                                    NSString* _Nullable operationID);

// 获取发出的群组申请列表
FOUNDATION_EXPORT void Open_im_sdkGetGroupApplicationListAsApplicant(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                                    NSString* _Nullable operationID);

// 设置群禁言
// isMute: 是否禁言
FOUNDATION_EXPORT void Open_im_sdkChangeGroupMute(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                 NSString* _Nullable operationID, 
                                                 NSString* _Nullable groupID, 
                                                 BOOL isMute);

// 设置群成员禁言
// mutedSeconds: 禁言秒数
FOUNDATION_EXPORT void Open_im_sdkChangeGroupMemberMute(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                       NSString* _Nullable operationID, 
                                                       NSString* _Nullable groupID, 
                                                       NSString* _Nullable userID, 
                                                       long mutedSeconds);

// 判断是否已加入群组
FOUNDATION_EXPORT void Open_im_sdkIsJoinGroup(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                             NSString* _Nullable operationID, 
                                             NSString* _Nullable groupID);

// 获取群组中的用户
// userIDList: 用户ID列表JSON数组
FOUNDATION_EXPORT void Open_im_sdkGetUsersInGroup(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                 NSString* _Nullable operationID, 
                                                 NSString* _Nullable groupID, 
                                                 NSString* _Nullable userIDList);
```

### 用户收藏管理

```objc
// 添加用户收藏
// Type: 收藏类型
// uuid: 唯一标识
// value: 收藏内容
FOUNDATION_EXPORT void Open_im_sdkAddUserCommand(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                NSString* _Nullable operationID, 
                                                int32_t Type, 
                                                NSString* _Nullable uuid, 
                                                NSString* _Nullable value);

// 删除用户收藏
FOUNDATION_EXPORT void Open_im_sdkDeleteUserCommand(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                   NSString* _Nullable operationID, 
                                                   int32_t Type, 
                                                   NSString* _Nullable uuid);

// 获取所有用户收藏
FOUNDATION_EXPORT void Open_im_sdkGetAllUserCommands(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                    NSString* _Nullable operationID, 
                                                    int32_t Type);
```

### 其他功能

```objc
// 获取@所有人标记
FOUNDATION_EXPORT NSString* _Nonnull Open_im_sdkGetAtAllTag(NSString* _Nullable operationID);

// 设置应用后台状态
// isBackground: 是否在后台
FOUNDATION_EXPORT void Open_im_sdkSetAppBackgroundStatus(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                        NSString* _Nullable operationID, 
                                                        BOOL isBackground);

// 设置应用角标
// appUnreadCount: 未读数
FOUNDATION_EXPORT void Open_im_sdkSetAppBadge(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                             NSString* _Nullable operationID, 
                                             int32_t appUnreadCount);

// 上传文件
// req: 上传请求JSON对象
// progress: 上传进度回调
FOUNDATION_EXPORT void Open_im_sdkUploadFile(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                            NSString* _Nullable operationID, 
                                            NSString* _Nullable req, 
                                            id<Open_im_sdk_callbackUploadFileCallback> _Nullable progress);

// 上传日志
// line: 行号
// ex: 异常信息
// progress: 上传进度回调
FOUNDATION_EXPORT void Open_im_sdkUploadLogs(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                            NSString* _Nullable operationID, 
                                            long line, 
                                            NSString* _Nullable ex, 
                                            id<Open_im_sdk_callbackUploadLogProgress> _Nullable progress);

// 更新FCM令牌
// fcmToken: FCM令牌
// expireTime: 过期时间
FOUNDATION_EXPORT void Open_im_sdkUpdateFcmToken(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                NSString* _Nullable operationID, 
                                                NSString* _Nullable fcmToken, 
                                                int64_t expireTime);

// 网络状态改变
FOUNDATION_EXPORT void Open_im_sdkNetworkStatusChanged(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                                      NSString* _Nullable operationID);

// 记录日志
// logLevel: 日志级别
// file: 文件名
// line: 行号
// msgs: 消息
// err: 错误信息
// keyAndValue: 键值对
FOUNDATION_EXPORT void Open_im_sdkLogs(id<Open_im_sdk_callbackBase> _Nullable callback, 
                                      NSString* _Nullable operationID, 
                                      long logLevel, 
                                      NSString* _Nullable file, 
                                      long line, 
                                      NSString* _Nullable msgs, 
                                      NSString* _Nullable err, 
                                      NSString* _Nullable keyAndValue);

// 检查资源加载状态
// uSDK: SDK实例
// funcName: 函数名
FOUNDATION_EXPORT BOOL Open_im_sdkCheckResourceLoad(Open_im_sdkLoginMgr* _Nullable uSDK, 
                                                   NSString* _Nullable funcName, 
                                                   NSError* _Nullable* _Nullable error);
```

### 监听器设置

```objc
// 设置高级消息监听器
FOUNDATION_EXPORT void Open_im_sdkSetAdvancedMsgListener(id<Open_im_sdk_callbackOnAdvancedMsgListener> _Nullable listener);

// 设置批量消息监听器
FOUNDATION_EXPORT void Open_im_sdkSetBatchMsgListener(id<Open_im_sdk_callbackOnBatchMsgListener> _Nullable listener);

// 设置会话监听器
FOUNDATION_EXPORT void Open_im_sdkSetConversationListener(id<Open_im_sdk_callbackOnConversationListener> _Nullable listener);

// 设置自定义业务监听器
FOUNDATION_EXPORT void Open_im_sdkSetCustomBusinessListener(id<Open_im_sdk_callbackOnCustomBusinessListener> _Nullable listener);

// 设置好友关系监听器
FOUNDATION_EXPORT void Open_im_sdkSetFriendListener(id<Open_im_sdk_callbackOnFriendshipListener> _Nullable listener);

// 设置群组监听器
FOUNDATION_EXPORT void Open_im_sdkSetGroupListener(id<Open_im_sdk_callbackOnGroupListener> _Nullable listener);

// 设置消息键值信息监听器
FOUNDATION_EXPORT void Open_im_sdkSetMessageKvInfoListener(id<Open_im_sdk_callbackOnMessageKvInfoListener> _Nullable listener);

// 设置用户监听器
FOUNDATION_EXPORT void Open_im_sdkSetUserListener(id<Open_im_sdk_callbackOnUserListener> _Nullable listener);
```

## 回调接口

### Open_im_sdk_callbackBase

基础回调接口，所有操作回调都继承此接口。

```objc
@protocol Open_im_sdk_callbackBase <NSObject>
// 操作失败回调
// errCode: 错误码
// errMsg: 错误信息
- (void)onError:(int32_t)errCode errMsg:(NSString* _Nullable)errMsg;

// 操作成功回调
// data: 返回数据JSON字符串
- (void)onSuccess:(NSString* _Nullable)data;
@end
```

### Open_im_sdk_callbackOnConnListener

连接状态监听器。

```objc
@protocol Open_im_sdk_callbackOnConnListener <NSObject>
// 连接失败
- (void)onConnectFailed:(int32_t)errCode errMsg:(NSString* _Nullable)errMsg;

// 连接成功
- (void)onConnectSuccess;

// 正在连接
- (void)onConnecting;

// 被踢下线
- (void)onKickedOffline;

// 用户令牌过期
- (void)onUserTokenExpired;

// 用户令牌无效
- (void)onUserTokenInvalid:(NSString* _Nullable)errMsg;
@end
```

### Open_im_sdk_callbackOnAdvancedMsgListener

高级消息监听器。

```objc
@protocol Open_im_sdk_callbackOnAdvancedMsgListener <NSObject>
// 消息被删除
- (void)onMsgDeleted:(NSString* _Nullable)message;

// 收到新消息撤回
- (void)onNewRecvMessageRevoked:(NSString* _Nullable)messageRevoked;

// 收到C2C已读回执
- (void)onRecvC2CReadReceipt:(NSString* _Nullable)msgReceiptList;

// 收到新消息
- (void)onRecvNewMessage:(NSString* _Nullable)message;

// 收到离线新消息
- (void)onRecvOfflineNewMessage:(NSString* _Nullable)message;

// 收到仅在线消息
- (void)onRecvOnlineOnlyMessage:(NSString* _Nullable)message;
@end
```

### Open_im_sdk_callbackOnBatchMsgListener

批量消息监听器。

```objc
@protocol Open_im_sdk_callbackOnBatchMsgListener <NSObject>
// 收到新消息（批量）
- (void)onRecvNewMessages:(NSString* _Nullable)messageList;

// 收到离线新消息（批量）
- (void)onRecvOfflineNewMessages:(NSString* _Nullable)messageList;
@end
```

### Open_im_sdk_callbackOnConversationListener

会话监听器。

```objc
@protocol Open_im_sdk_callbackOnConversationListener <NSObject>
// 会话改变
- (void)onConversationChanged:(NSString* _Nullable)conversationList;

// 会话用户输入状态改变
- (void)onConversationUserInputStatusChanged:(NSString* _Nullable)change;

// 新会话
- (void)onNewConversation:(NSString* _Nullable)conversationList;

// 同步服务器失败
// reinstalled: 是否重新安装
- (void)onSyncServerFailed:(BOOL)reinstalled;

// 同步服务器完成
- (void)onSyncServerFinish:(BOOL)reinstalled;

// 同步服务器进度
// progress: 进度值
- (void)onSyncServerProgress:(long)progress;

// 同步服务器开始
- (void)onSyncServerStart:(BOOL)reinstalled;

// 总未读消息数改变
- (void)onTotalUnreadMessageCountChanged:(int32_t)totalUnreadCount;
@end
```

### Open_im_sdk_callbackOnFriendshipListener

好友关系监听器。

```objc
@protocol Open_im_sdk_callbackOnFriendshipListener <NSObject>
// 添加黑名单
- (void)onBlackAdded:(NSString* _Nullable)blackInfo;

// 删除黑名单
- (void)onBlackDeleted:(NSString* _Nullable)blackInfo;

// 添加好友
- (void)onFriendAdded:(NSString* _Nullable)friendInfo;

// 好友申请被接受
- (void)onFriendApplicationAccepted:(NSString* _Nullable)friendApplication;

// 收到好友申请
- (void)onFriendApplicationAdded:(NSString* _Nullable)friendApplication;

// 好友申请被删除
- (void)onFriendApplicationDeleted:(NSString* _Nullable)friendApplication;

// 好友申请被拒绝
- (void)onFriendApplicationRejected:(NSString* _Nullable)friendApplication;

// 删除好友
- (void)onFriendDeleted:(NSString* _Nullable)friendInfo;

// 好友信息改变
- (void)onFriendInfoChanged:(NSString* _Nullable)friendInfo;
@end
```

### Open_im_sdk_callbackOnGroupListener

群组监听器。

```objc
@protocol Open_im_sdk_callbackOnGroupListener <NSObject>
// 群申请被接受
- (void)onGroupApplicationAccepted:(NSString* _Nullable)groupApplication;

// 收到群申请
- (void)onGroupApplicationAdded:(NSString* _Nullable)groupApplication;

// 群申请被删除
- (void)onGroupApplicationDeleted:(NSString* _Nullable)groupApplication;

// 群申请被拒绝
- (void)onGroupApplicationRejected:(NSString* _Nullable)groupApplication;

// 群被解散
- (void)onGroupDismissed:(NSString* _Nullable)groupInfo;

// 群信息改变
- (void)onGroupInfoChanged:(NSString* _Nullable)groupInfo;

// 群成员增加
- (void)onGroupMemberAdded:(NSString* _Nullable)groupMemberInfo;

// 群成员删除
- (void)onGroupMemberDeleted:(NSString* _Nullable)groupMemberInfo;

// 群成员信息改变
- (void)onGroupMemberInfoChanged:(NSString* _Nullable)groupMemberInfo;

// 加入新群组
- (void)onJoinedGroupAdded:(NSString* _Nullable)groupInfo;

// 退出群组
- (void)onJoinedGroupDeleted:(NSString* _Nullable)groupInfo;
@end
```

### Open_im_sdk_callbackOnUserListener

用户监听器。

```objc
@protocol Open_im_sdk_callbackOnUserListener <NSObject>
// 自己信息更新
- (void)onSelfInfoUpdated:(NSString* _Nullable)userInfo;

// 用户收藏添加
- (void)onUserCommandAdd:(NSString* _Nullable)userCommand;

// 用户收藏删除
- (void)onUserCommandDelete:(NSString* _Nullable)userCommand;

// 用户收藏更新
- (void)onUserCommandUpdate:(NSString* _Nullable)userCommand;

// 用户状态改变
- (void)onUserStatusChanged:(NSString* _Nullable)userOnlineStatus;
@end
```

### Open_im_sdk_callbackOnCustomBusinessListener

自定义业务监听器。

```objc
@protocol Open_im_sdk_callbackOnCustomBusinessListener <NSObject>
// 收到自定义业务消息
- (void)onRecvCustomBusinessMessage:(NSString* _Nullable)businessMessage;
@end
```

### Open_im_sdk_callbackOnMessageKvInfoListener

消息键值信息监听器。

```objc
@protocol Open_im_sdk_callbackOnMessageKvInfoListener <NSObject>
// 消息键值信息改变
- (void)onMessageKvInfoChanged:(NSString* _Nullable)messageChangedList;
@end
```

### Open_im_sdk_callbackOnSignalingListener

信令监听器。

```objc
@protocol Open_im_sdk_callbackOnSignalingListener <NSObject>
// 挂断
- (void)onHangUp:(NSString* _Nullable)hangUpCallback;

// 邀请被取消
- (void)onInvitationCancelled:(NSString* _Nullable)invitationCancelledCallback;

// 邀请超时
- (void)onInvitationTimeout:(NSString* _Nullable)invitationTimeoutCallback;

// 被邀请者接受
- (void)onInviteeAccepted:(NSString* _Nullable)inviteeAcceptedCallback;

// 被邀请者在其他设备接受
- (void)onInviteeAcceptedByOtherDevice:(NSString* _Nullable)inviteeAcceptedCallback;

// 被邀请者拒绝
- (void)onInviteeRejected:(NSString* _Nullable)inviteeRejectedCallback;

// 被邀请者在其他设备拒绝
- (void)onInviteeRejectedByOtherDevice:(NSString* _Nullable)inviteeRejectedCallback;

// 收到新邀请
- (void)onReceiveNewInvitation:(NSString* _Nullable)receiveNewInvitationCallback;

// 房间参与者已连接
- (void)onRoomParticipantConnected:(NSString* _Nullable)onRoomParticipantConnectedCallback;

// 房间参与者断开连接
- (void)onRoomParticipantDisconnected:(NSString* _Nullable)onRoomParticipantDisconnectedCallback;
@end
```

### Open_im_sdk_callbackSendMsgCallBack

发送消息回调。

```objc
@protocol Open_im_sdk_callbackSendMsgCallBack <NSObject>
// 发送失败
- (void)onError:(int32_t)errCode errMsg:(NSString* _Nullable)errMsg;

// 发送进度
// progress: 进度值(0-100)
- (void)onProgress:(long)progress;

// 发送成功
- (void)onSuccess:(NSString* _Nullable)data;
@end
```

### Open_im_sdk_callbackUploadFileCallback

文件上传回调。

```objc
@protocol Open_im_sdk_callbackUploadFileCallback <NSObject>
// 打开文件
// size: 文件大小
- (void)open:(int64_t)size;

// 设置分片大小
// partSize: 每个分片大小
// num: 分片数量
- (void)partSize:(int64_t)partSize num:(long)num;

// 哈希进度
// index: 分片索引
// size: 分片大小
// partHash: 分片哈希值
- (void)hashPartProgress:(long)index size:(int64_t)size partHash:(NSString* _Nullable)partHash;

// 哈希完成
// partsHash: 所有分片哈希
// fileHash: 文件哈希
- (void)hashPartComplete:(NSString* _Nullable)partsHash fileHash:(NSString* _Nullable)fileHash;

// 生成上传ID
- (void)uploadID:(NSString* _Nullable)uploadID;

// 分片上传完成
// index: 分片索引
// partSize: 分片大小
// partHash: 分片哈希值
- (void)uploadPartComplete:(long)index partSize:(int64_t)partSize partHash:(NSString* _Nullable)partHash;

// 上传完成
// fileSize: 文件大小
// streamSize: 流大小
// storageSize: 存储大小
- (void)uploadComplete:(int64_t)fileSize streamSize:(int64_t)streamSize storageSize:(int64_t)storageSize;

// 完成
// size: 最终大小
// url: 文件URL
// typ: 文件类型
- (void)complete:(int64_t)size url:(NSString* _Nullable)url typ:(long)typ;
@end
```

### Open_im_sdk_callbackUploadLogProgress

日志上传进度回调。

```objc
@protocol Open_im_sdk_callbackUploadLogProgress <NSObject>
// 上传进度
// current: 当前大小
// size: 总大小
- (void)onProgress:(int64_t)current size:(int64_t)size;
@end
```

### Open_im_sdk_callbackOnListenerForService

服务监听器（用于后台服务）。

```objc
@protocol Open_im_sdk_callbackOnListenerForService <NSObject>
// 好友申请被接受
- (void)onFriendApplicationAccepted:(NSString* _Nullable)friendApplication;

// 收到好友申请
- (void)onFriendApplicationAdded:(NSString* _Nullable)friendApplication;

// 群申请被接受
- (void)onGroupApplicationAccepted:(NSString* _Nullable)groupApplication;

// 收到群申请
- (void)onGroupApplicationAdded:(NSString* _Nullable)groupApplication;

// 收到新消息
- (void)onRecvNewMessage:(NSString* _Nullable)message;
@end
```

## 常量定义

```objc
// 登录状态
FOUNDATION_EXPORT const int64_t Open_im_sdkLogged;        // 已登录
FOUNDATION_EXPORT const int64_t Open_im_sdkLogging;       // 登录中
FOUNDATION_EXPORT const int64_t Open_im_sdkLogoutStatus;  // 未登录

// 退出提示
FOUNDATION_EXPORT NSString* _Nonnull const Open_im_sdkLogoutTips;
```

## 错误处理

### Universeerror

通用错误接口。

```objc
@protocol Universeerror <NSObject>
// 获取错误描述
- (NSString* _Nonnull)error;
@end
```

## 引用管理

### GoSeqRef

用于在语言边界间传递对象的引用管理类。

```objc
@interface GoSeqRef : NSObject {
}
// 引用编号
@property(readonly) int32_t refnum;

// 关联的对象（代表Go对象时为NULL）
@property(strong) id obj;

// 初始化方法
- (instancetype)initWithRefnum:(int32_t)refnum obj:(id)obj;

// 增加引用计数
- (int32_t)incNum;
@end
```

### goSeqRefInterface

引用接口协议。

```objc
@protocol goSeqRefInterface
// 获取引用
-(GoSeqRef*) _ref;
@end
```

## 使用示例

### 初始化SDK

```objc
// 设置连接监听器
id<Open_im_sdk_callbackOnConnListener> connListener = [[MyConnListener alloc] init];

// 配置信息
NSDictionary *config = @{
    @"platform": @(5),  // iOS平台
    @"apiAddr": @"http://your-server.com",
    @"wsAddr": @"ws://your-server.com",
    @"dataDir": [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) firstObject],
    @"logLevel": @(3),
    @"isLogStandardOutput": @(YES)
};

NSData *configData = [NSJSONSerialization dataWithJSONObject:config options:0 error:nil];
NSString *configStr = [[NSString alloc] initWithData:configData encoding:NSUTF8StringEncoding];

// 初始化SDK
BOOL success = Open_im_sdkInitSDK(connListener, @"operationID", configStr);
```

### 登录

```objc
// 实现登录回调
@interface LoginCallback : NSObject <Open_im_sdk_callbackBase>
@end

@implementation LoginCallback
- (void)onSuccess:(NSString *)data {
    NSLog(@"登录成功: %@", data);
}

- (void)onError:(int32_t)errCode errMsg:(NSString *)errMsg {
    NSLog(@"登录失败: %d - %@", errCode, errMsg);
}
@end

// 执行登录
LoginCallback *callback = [[LoginCallback alloc] init];
Open_im_sdkLogin(callback, @"operationID", @"userID", @"token");
```

### 发送消息

```objc
// 创建文本消息
NSString *message = Open_im_sdkCreateTextMessage(@"operationID", @"Hello, World!");

// 实现发送回调
@interface SendMessageCallback : NSObject <Open_im_sdk_callbackSendMsgCallBack>
@end

@implementation SendMessageCallback
- (void)onSuccess:(NSString *)data {
    NSLog(@"消息发送成功: %@", data);
}

- (void)onError:(int32_t)errCode errMsg:(NSString *)errMsg {
    NSLog(@"消息发送失败: %d - %@", errCode, errMsg);
}

- (void)onProgress:(long)progress {
    NSLog(@"发送进度: %ld%%", progress);
}
@end

// 发送消息
SendMessageCallback *callback = [[SendMessageCallback alloc] init];
Open_im_sdkSendMessage(callback, @"operationID", message, @"receiverID", nil, nil, NO);
```

### 设置消息监听器

```objc
// 实现消息监听器
@interface MessageListener : NSObject <Open_im_sdk_callbackOnAdvancedMsgListener>
@end

@implementation MessageListener
- (void)onRecvNewMessage:(NSString *)message {
    NSLog(@"收到新消息: %@", message);
    // 解析消息JSON并处理
}

- (void)onMsgDeleted:(NSString *)message {
    NSLog(@"消息被删除: %@", message);
}

// ... 实现其他方法
@end

// 设置监听器
MessageListener *msgListener = [[MessageListener alloc] init];
Open_im_sdkSetAdvancedMsgListener(msgListener);
```

## 注意事项

1. **JSON数据格式**：大部分参数和返回值都是JSON字符串格式，需要进行序列化和反序列化处理。

2. **操作ID**：每个操作都需要提供一个唯一的operationID，用于追踪和调试。

3. **回调处理**：所有网络操作都是异步的，需要通过回调接口处理结果。

4. **内存管理**：SDK使用引用计数管理内存，正确使用GoSeqRef避免内存泄漏。

5. **线程安全**：回调可能在非主线程执行，更新UI时需要切换到主线程。

6. **错误处理**：检查每个操作的错误码，进行适当的错误处理。

7. **监听器生命周期**：确保监听器对象在SDK使用期间保持存活。

8. **初始化顺序**：必须先调用InitSDK，然后设置各种监听器，最后执行登录。

## 版本兼容性

- iOS 9.0+
- Xcode 11.0+
- 支持Objective-C和Swift

## 更新日志

版本 3.8.3-3：
- 修复踢出群成员的问题
- 性能优化和稳定性改进