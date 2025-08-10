/// Tencent IM SDK Plugin 兼容层
/// 
/// 这个文件模拟 tencent_cloud_chat_sdk 包的结构
/// 让业务代码可以通过 import 'package:tencent_cloud_chat_sdk/tencent_im_sdk_plugin.dart' 访问

library tencent_im_sdk_plugin;

// 直接导出插件类
export 'src/manager_ext/tencent_im_sdk_plugin.dart';

// 导出管理器类（某些代码可能需要）
export 'src/manager_ext/v2_tim_manager.dart' show V2TIMManager;