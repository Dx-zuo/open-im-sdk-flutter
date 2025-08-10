/// TencentImSDKPlugin 兼容层 - 让 Tencent Cloud Chat UI 可以使用 OpenIM SDK
///
/// 这个文件提供了 TencentImSDKPlugin 的 OpenIM 实现

import 'package:flutter/widgets.dart';
import 'v2_tim_manager.dart';

typedef TencentCloudChatPluginTapFn = bool Function(Map<String, String> data);

/// TencentImSDKPlugin - 主插件类
/// 
/// 提供 V2TIMManager 单例实例给 Tencent Cloud Chat UI 组件使用
class TencentImSDKPlugin {
  static V2TIMManager? manager;

  /// 获取 V2TIMManager 单例实例
  static V2TIMManager managerInstance() {
    manager ??= V2TIMManager();
    return manager!;
  }

  /// v2TIMManager 静态实例 - 某些组件直接访问这个
  static V2TIMManager v2TIMManager = V2TIMManager();
}

/// TencentCloudChatPlugin - 插件基类
/// 
/// 第三方插件需要继承这个类来实现自定义功能
abstract class TencentCloudChatPlugin {
  String name = "";
  String version = "";
  String description = "";
  String author = "";

  /// 初始化插件
  Future<Map<String, dynamic>> init(String? data);
  
  /// 反初始化插件
  Future<Map<String, dynamic>> unInit(String? data);
  
  /// 获取插件实例
  TencentCloudChatPlugin getInstance();
  
  /// 异步调用方法
  Future<Map<String, dynamic>> callMethod({
    required String methodName,
    String? data,
  });
  
  /// 异步获取Widget
  Future<Widget?> getWidget({
    required String methodName,
    Map<String, String>? data,
    Map<String, TencentCloudChatPluginTapFn>? fns,
  });
  
  /// 同步调用方法
  Map<String, dynamic> callMethodSync({
    required String methodName,
    String? data,
  });
  
  /// 同步获取Widget
  Widget? getWidgetSync({
    required String methodName,
    Map<String, String>? data,
    Map<String, TencentCloudChatPluginTapFn>? fns,
  });
}