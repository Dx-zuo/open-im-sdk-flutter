/// Tencent Cloud Chat SDK 兼容层
/// 
/// 这个文件提供了与 Tencent Cloud Chat SDK 完全兼容的 API
/// 让 Tencent Cloud Chat UI 组件可以无缝使用 OpenIM SDK

library tencent_cloud_chat_sdk;

// 导出 V2Tim 管理器
export 'src/manager_ext/v2_tim_manager.dart';
export 'src/manager_ext/v2_tim_message_manager.dart';
export 'src/manager_ext/v2_tim_group_manager.dart';
export 'src/manager_ext/v2_tim_conversation_manager.dart';
export 'src/manager_ext/v2_tim_friendship_manager.dart';
export 'src/manager_ext/v2_tim_offline_push_manager.dart';
export 'src/manager_ext/v2_tim_signaling_manager.dart';

// 导出插件系统
export 'src/manager_ext/tencent_im_sdk_plugin.dart';

// 导出 V2Tim 模型
export 'src/models_ext/v2_tim_models.dart';
export 'src/models_ext/v2_tim_callbacks.dart';
export 'src/models_ext/v2_tim_enums.dart';

// 重新导出原始 OpenIM 的必要类型
export 'src/models/message.dart';
export 'src/models/group_info.dart';
export 'src/models/user_info.dart';
export 'src/models/conversation_info.dart';
export 'src/models/search_info.dart';
export 'src/models/notification_info.dart';