/// V2Tim 枚举定义 - 补充缺失的枚举类型

// ============ 好友相关枚举 ============

/// 好友响应类型 - 使用 enum 兼容旧代码
enum FriendResponseTypeEnum {
  V2TIM_FRIEND_ACCEPT_AGREE,
  V2TIM_FRIEND_ACCEPT_AGREE_AND_ADD,
  V2TIM_FRIEND_REJECT,
}

extension FriendResponseTypeEnumExt on FriendResponseTypeEnum {
  int get value => index;
  
  static FriendResponseTypeEnum fromValue(int value) {
    return FriendResponseTypeEnum.values[value];
  }
}

/// 好友申请类型 - 使用 enum 兼容旧代码
enum FriendApplicationTypeEnum {
  V2TIM_FRIEND_APPLICATION_COME_IN,
  V2TIM_FRIEND_APPLICATION_SEND_OUT,
  V2TIM_FRIEND_APPLICATION_BOTH,
}

extension FriendApplicationTypeEnumExt on FriendApplicationTypeEnum {
  int get value => index;
  
  static FriendApplicationTypeEnum fromValue(int value) {
    return FriendApplicationTypeEnum.values[value];
  }
}

/// 好友类型 - 使用 enum 兼容旧代码
enum FriendTypeEnum {
  V2TIM_FRIEND_TYPE_SINGLE,
  V2TIM_FRIEND_TYPE_BOTH,
}

extension FriendTypeEnumExt on FriendTypeEnum {
  int get value => index;
  
  static FriendTypeEnum fromValue(int value) {
    return FriendTypeEnum.values[value];
  }
}

// ============ 群组相关枚举 ============

/// 群成员过滤类型 - 使用 enum 兼容旧代码
enum GroupMemberFilterTypeEnum {
  V2TIM_GROUP_MEMBER_FILTER_ALL,
  V2TIM_GROUP_MEMBER_FILTER_OWNER,
  V2TIM_GROUP_MEMBER_FILTER_ADMIN,
  V2TIM_GROUP_MEMBER_FILTER_COMMON,
}

extension GroupMemberFilterTypeEnumExt on GroupMemberFilterTypeEnum {
  int get value => index;
  
  static GroupMemberFilterTypeEnum fromValue(int value) {
    return GroupMemberFilterTypeEnum.values[value];
  }
}

/// 群成员角色类型
class GroupMemberRoleType {
  static const int V2TIM_GROUP_MEMBER_ROLE_MEMBER = 200;
  static const int V2TIM_GROUP_MEMBER_ROLE_ADMIN = 300;
  static const int V2TIM_GROUP_MEMBER_ROLE_OWNER = 400;
}

/// 群申请类型 - 使用 enum 兼容旧代码
enum GroupApplicationTypeEnum {
  V2TIM_GROUP_APPLICATION_GET_TYPE_JOIN,
  V2TIM_GROUP_APPLICATION_GET_TYPE_INVITED,
}

extension GroupApplicationTypeEnumExt on GroupApplicationTypeEnum {
  int get value => index;
  List<GroupApplicationTypeEnum> get values => GroupApplicationTypeEnum.values;
  
  static GroupApplicationTypeEnum fromValue(int value) {
    return GroupApplicationTypeEnum.values[value];
  }
}

/// 群加入选项
class GroupAddOptTypeEnum {
  static const int V2TIM_GROUP_ADD_FORBID = 0;
  static const int V2TIM_GROUP_ADD_AUTH = 1;
  static const int V2TIM_GROUP_ADD_ANY = 2;
}

/// 群类型
class GroupTypeEnum {
  static const String V2TIM_GROUP_TYPE_WORK = "Work";
  static const String V2TIM_GROUP_TYPE_PUBLIC = "Public";
  static const String V2TIM_GROUP_TYPE_MEETING = "Meeting";
  static const String V2TIM_GROUP_TYPE_AVCHATROOM = "AVChatRoom";
  static const String V2TIM_GROUP_TYPE_COMMUNITY = "Community";
}

// ============ 消息相关枚举 ============

/// 消息优先级
class MessagePriorityEnum {
  static const int V2TIM_PRIORITY_DEFAULT = 0;
  static const int V2TIM_PRIORITY_LOW = 1;
  static const int V2TIM_PRIORITY_NORMAL = 2;
  static const int V2TIM_PRIORITY_HIGH = 3;
}

/// 消息状态
class MessageStatusEnum {
  static const int V2TIM_MSG_STATUS_SENDING = 1;
  static const int V2TIM_MSG_STATUS_SEND_SUCC = 2;
  static const int V2TIM_MSG_STATUS_SEND_FAIL = 3;
  static const int V2TIM_MSG_STATUS_HAS_DELETED = 4;
  static const int V2TIM_MSG_STATUS_LOCAL_IMPORTED = 5;
  static const int V2TIM_MSG_STATUS_LOCAL_REVOKED = 6;
}

/// 消息元素类型
class MessageElemTypeEnum {
  static const int V2TIM_ELEM_TYPE_NONE = 0;
  static const int V2TIM_ELEM_TYPE_TEXT = 1;
  static const int V2TIM_ELEM_TYPE_CUSTOM = 2;
  static const int V2TIM_ELEM_TYPE_IMAGE = 3;
  static const int V2TIM_ELEM_TYPE_SOUND = 4;
  static const int V2TIM_ELEM_TYPE_VIDEO = 5;
  static const int V2TIM_ELEM_TYPE_FILE = 6;
  static const int V2TIM_ELEM_TYPE_LOCATION = 7;
  static const int V2TIM_ELEM_TYPE_FACE = 8;
  static const int V2TIM_ELEM_TYPE_GROUP_TIPS = 9;
  static const int V2TIM_ELEM_TYPE_MERGER = 10;
}

// ============ 会话相关枚举 ============

/// 会话类型
class ConversationTypeEnum {
  static const int V2TIM_C2C = 1;
  static const int V2TIM_GROUP = 2;
  static const int V2TIM_SYSTEM = 3;
}

/// 接收消息选项 - 使用 enum 兼容旧代码  
enum ReceiveMsgOptEnum {
  V2TIM_RECEIVE_MESSAGE,
  V2TIM_NOT_RECEIVE_MESSAGE,
  V2TIM_RECEIVE_NOT_NOTIFY_MESSAGE,
}

extension ReceiveMsgOptEnumExt on ReceiveMsgOptEnum {
  int get value => index;
  
  static ReceiveMsgOptEnum fromValue(int value) {
    return ReceiveMsgOptEnum.values[value];
  }
}

// ============ 用户相关枚举 ============

/// 用户状态
class UserStatusTypeEnum {
  static const int V2TIM_USER_STATUS_UNKNOWN = 0;
  static const int V2TIM_USER_STATUS_ONLINE = 1;
  static const int V2TIM_USER_STATUS_OFFLINE = 2;
  static const int V2TIM_USER_STATUS_UNLOGINED = 3;
}

/// 性别
class GenderEnum {
  static const int V2TIM_GENDER_UNKNOWN = 0;
  static const int V2TIM_GENDER_MALE = 1;
  static const int V2TIM_GENDER_FEMALE = 2;
}

/// 好友验证类型
class AllowTypeEnum {
  static const int V2TIM_FRIEND_ALLOW_ANY = 0;
  static const int V2TIM_FRIEND_NEED_CONFIRM = 1;
  static const int V2TIM_FRIEND_DENY_ANY = 2;
}

// ============ 其他枚举 ============

/// 日志级别
class LogLevelEnum {
  static const int V2TIM_LOG_NONE = 0;
  static const int V2TIM_LOG_DEBUG = 3;
  static const int V2TIM_LOG_INFO = 4;
  static const int V2TIM_LOG_WARN = 5;
  static const int V2TIM_LOG_ERROR = 6;
}

/// 登录状态
class LoginStatusEnum {
  static const int V2TIM_STATUS_LOGINED = 1;
  static const int V2TIM_STATUS_LOGINING = 2;
  static const int V2TIM_STATUS_LOGOUT = 3;
}

/// 平台类型
class PlatformEnum {
  static const int V2TIM_PLATFORM_IOS = 1;
  static const int V2TIM_PLATFORM_ANDROID = 2;
  static const int V2TIM_PLATFORM_WINDOWS = 3;
  static const int V2TIM_PLATFORM_MAC = 4;
  static const int V2TIM_PLATFORM_WEB = 5;
}

/// 图片类型
class ImageTypeEnum {
  static const int V2TIM_IMAGE_TYPE_ORIGIN = 0;
  static const int V2TIM_IMAGE_TYPE_THUMB = 1;
  static const int V2TIM_IMAGE_TYPE_LARGE = 2;
}

/// 历史消息获取类型
class HistoryMessageGetTypeEnum {
  static const int V2TIM_GET_LOCAL_OLDER_MSG = 1;
  static const int V2TIM_GET_LOCAL_NEWER_MSG = 2;
  static const int V2TIM_GET_CLOUD_OLDER_MSG = 3;
  static const int V2TIM_GET_CLOUD_NEWER_MSG = 4;
}

/// 历史消息获取类型别名（兼容不同的命名）
typedef HistoryMsgGetTypeEnum = HistoryMessageGetTypeEnum;

/// 群 @ 类型
class GroupAtTypeEnum {
  static const int V2TIM_AT_ME = 1;
  static const int V2TIM_AT_ALL = 2;
  static const int V2TIM_AT_ALL_AT_ME = 3;
}

/// 会话标记类型
class ConversationMarkTypeEnum {
  static const int V2TIM_CONVERSATION_MARK_TYPE_STAR = 0x1;
  static const int V2TIM_CONVERSATION_MARK_TYPE_UNREAD = 0x2;
  static const int V2TIM_CONVERSATION_MARK_TYPE_FOLD = 0x4;
  static const int V2TIM_CONVERSATION_MARK_TYPE_HIDE = 0x8;
}

/// 关键字匹配类型
class KeywordListMatchTypeEnum {
  static const int V2TIM_KEYWORD_LIST_MATCH_TYPE_OR = 0;
  static const int V2TIM_KEYWORD_LIST_MATCH_TYPE_AND = 1;
}