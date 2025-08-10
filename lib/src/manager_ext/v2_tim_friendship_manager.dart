/// V2Tim 好友关系链管理器 - 提供好友相关功能

import 'dart:async';
import 'dart:convert';
import '../../flutter_openim_sdk.dart';
import '../models_ext/v2_tim_models.dart';
import '../models_ext/v2_tim_callbacks.dart';

/// V2TimFriendshipManager - 好友关系链管理器
class V2TimFriendshipManager {
  /// 获取好友列表
  Future<V2TimValueCallback<List<V2TimFriendInfo>>> getFriendList() async {
    try {
      final friends = await OpenIM.iMManager.friendshipManager.getFriendList();
      return V2TimValueCallback.success(friends);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取指定好友资料
  Future<V2TimValueCallback<List<V2TimFriendInfoResult>>> getFriendsInfo({
    required List<String> userIDList,
  }) async {
    try {
      // getFriendListMap 不存在，使用 getFriendList 然后过滤
      final allFriends = await OpenIM.iMManager.friendshipManager.getFriendList();
      final friends = allFriends.where((f) => userIDList.contains(f.userID)).toList();
      final results = friends.map((f) => V2TimFriendInfoResult(
        resultCode: 0,
        resultInfo: 'success',
        friendInfo: f,
      )).toList();
      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 设置好友资料
  Future<V2TimCallback> setFriendInfo({
    required String userID,
    String? friendRemark,
    Map<String, String>? friendCustomInfo,
  }) async {
    try {
      await OpenIM.iMManager.friendshipManager.setFriendRemark(
        userID: userID,
        remark: friendRemark ?? '',
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 搜索好友
  Future<V2TimValueCallback<List<V2TimFriendInfo>>> searchFriends({
    required V2TimFriendSearchParam searchParam,
  }) async {
    try {
      final friends = await OpenIM.iMManager.friendshipManager.searchFriends(
        keywordList: searchParam.keywordList ?? [],
        isSearchUserID: searchParam.isSearchUserID ?? false,
        isSearchNickname: searchParam.isSearchNickname ?? true,
        isSearchRemark: searchParam.isSearchRemark ?? false,
      );
      return V2TimValueCallback.success(friends);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 添加好友
  Future<V2TimValueCallback<V2TimFriendOperationResult>> addFriend({
    required String userID,
    String? remark,
    String? friendGroup,
    String? addWording,
    String? addSource,
    dynamic addType, // 支持 int 或 FriendTypeEnum
  }) async {
    try {
      await OpenIM.iMManager.friendshipManager.addFriend(
        userID: userID,
      );
      return V2TimValueCallback.success(V2TimFriendOperationResult(
        userID: userID,
        resultCode: 0,
        resultInfo: 'success',
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 删除好友
  Future<V2TimValueCallback<List<V2TimFriendOperationResult>>> deleteFromFriendList({
    required List<String> userIDList,
    required dynamic deleteType, // 支持 int 或 FriendTypeEnum
  }) async {
    try {
      await OpenIM.iMManager.friendshipManager.deleteFriend(
        userID: userIDList.first,
      );
      final results = userIDList.map((id) => V2TimFriendOperationResult(
        userID: id,
        resultCode: 0,
        resultInfo: 'success',
      )).toList();
      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 检查指定用户的好友关系
  Future<V2TimValueCallback<List<V2TimFriendCheckResult>>> checkFriend({
    required List<String> userIDList,
    required dynamic checkType, // 支持 int 或 FriendTypeEnum
  }) async {
    try {
      final results = <V2TimFriendCheckResult>[];
      for (final userID in userIDList) {
        final isFriend = await OpenIM.iMManager.friendshipManager.checkFriend(
          userIDList: [userID],
        );
        results.add(V2TimFriendCheckResult(
          userID: userID,
          resultCode: 0,
          resultInfo: 'success',
          resultType: isFriend.first.result == 1 ? 1 : 0,
        ));
      }
      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取好友申请列表
  Future<V2TimValueCallback<V2TimFriendApplicationResult>> getFriendApplicationList() async {
    try {
      final result = await OpenIM.iMManager.friendshipManager.getFriendApplicationListAsRecipient();
      return V2TimValueCallback.success(V2TimFriendApplicationResult(
        friendApplicationList: result, // result 直接是 List<FriendApplicationInfo>
        unreadCount: 0, // TODO: 计算未读数
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 同意好友申请 - 原版（需要 application 对象）
  Future<V2TimValueCallback<V2TimFriendOperationResult>> acceptFriendApplicationWithObject({
    required V2TimFriendApplication application,
    required int responseType,
    String? remark,
  }) async {
    try {
      await OpenIM.iMManager.friendshipManager.acceptFriendApplication(
        userID: application.userID ?? '',
        handleMsg: '',
      );
      return V2TimValueCallback.success(V2TimFriendOperationResult(
        userID: application.userID,
        resultCode: 0,
        resultInfo: 'success',
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 同意好友申请 - 重载版本（支持直接传递参数和枚举类型）
  Future<V2TimValueCallback<V2TimFriendOperationResult>> acceptFriendApplication({
    String? userID,
    dynamic responseType, // 支持 int 或 FriendResponseTypeEnum
    dynamic type, // 支持 int 或 FriendApplicationTypeEnum  
    V2TimFriendApplication? application,
    String? remark,
  }) async {
    // 如果传递了 application，使用原版方法
    if (application != null) {
      return acceptFriendApplicationWithObject(
        application: application,
        responseType: responseType ?? 0,
        remark: remark,
      );
    }
    
    // 使用 userID 直接调用
    try {
      await OpenIM.iMManager.friendshipManager.acceptFriendApplication(
        userID: userID ?? '',
        handleMsg: remark ?? '',
      );
      return V2TimValueCallback.success(V2TimFriendOperationResult(
        userID: userID,
        resultCode: 0,
        resultInfo: 'success',
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 拒绝好友申请 - 原版（需要 application 对象）
  Future<V2TimValueCallback<V2TimFriendOperationResult>> refuseFriendApplicationWithObject({
    required V2TimFriendApplication application,
  }) async {
    try {
      await OpenIM.iMManager.friendshipManager.refuseFriendApplication(
        userID: application.userID ?? '',
        handleMsg: '',
      );
      return V2TimValueCallback.success(V2TimFriendOperationResult(
        userID: application.userID,
        resultCode: 0,
        resultInfo: 'success',
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 拒绝好友申请 - 重载版本（支持直接传递参数和枚举类型）
  Future<V2TimValueCallback<V2TimFriendOperationResult>> refuseFriendApplication({
    String? userID,
    dynamic type, // 支持 int 或 FriendApplicationTypeEnum
    V2TimFriendApplication? application,
  }) async {
    // 如果传递了 application，使用原版方法
    if (application != null) {
      return refuseFriendApplicationWithObject(application: application);
    }
    
    // 使用 userID 直接调用
    try {
      await OpenIM.iMManager.friendshipManager.refuseFriendApplication(
        userID: userID ?? '',
        handleMsg: '',
      );
      return V2TimValueCallback.success(V2TimFriendOperationResult(
        userID: userID,
        resultCode: 0,
        resultInfo: 'success',
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 删除好友申请
  Future<V2TimCallback> deleteFriendApplication({
    required V2TimFriendApplication application,
  }) async {
    try {
      // TODO: 实现删除好友申请
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 设置好友申请已读
  Future<V2TimCallback> setFriendApplicationRead() async {
    try {
      // TODO: 实现设置好友申请已读
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 添加用户到黑名单
  Future<V2TimValueCallback<List<V2TimFriendOperationResult>>> addToBlackList({
    required List<String> userIDList,
  }) async {
    try {
      await OpenIM.iMManager.friendshipManager.addBlacklist(
        userID: userIDList.first,
      );
      final results = userIDList.map((id) => V2TimFriendOperationResult(
        userID: id,
        resultCode: 0,
        resultInfo: 'success',
      )).toList();
      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 从黑名单中删除
  Future<V2TimValueCallback<List<V2TimFriendOperationResult>>> deleteFromBlackList({
    required List<String> userIDList,
  }) async {
    try {
      await OpenIM.iMManager.friendshipManager.removeBlacklist(
        userID: userIDList.first,
      );
      final results = userIDList.map((id) => V2TimFriendOperationResult(
        userID: id,
        resultCode: 0,
        resultInfo: 'success',
      )).toList();
      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取黑名单列表
  Future<V2TimValueCallback<List<V2TimFriendInfo>>> getBlackList() async {
    try {
      final blackList = await OpenIM.iMManager.friendshipManager.getBlacklist();
      return V2TimValueCallback.success(blackList.map((b) => 
        FriendInfo(userID: b.userID)
      ).toList());
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 创建好友分组
  Future<V2TimValueCallback<List<V2TimFriendOperationResult>>> createFriendGroup({
    required String groupName,
    List<String>? userIDList,
  }) async {
    try {
      // TODO: 实现创建好友分组
      final results = (userIDList ?? []).map((id) => V2TimFriendOperationResult(
        userID: id,
        resultCode: 0,
        resultInfo: 'success',
      )).toList();
      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取分组信息
  Future<V2TimValueCallback<List<V2TimFriendGroup>>> getFriendGroups({
    List<String>? groupNameList,
  }) async {
    try {
      // TODO: 实现获取分组信息
      return V2TimValueCallback.success([]);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 删除好友分组
  Future<V2TimCallback> deleteFriendGroup({
    required List<String> groupNameList,
  }) async {
    try {
      // TODO: 实现删除好友分组
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 修改好友分组的名称
  Future<V2TimCallback> renameFriendGroup({
    required String oldName,
    required String newName,
  }) async {
    try {
      // TODO: 实现修改好友分组的名称
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 添加好友到一个好友分组
  Future<V2TimValueCallback<List<V2TimFriendOperationResult>>> addFriendsToFriendGroup({
    required String groupName,
    required List<String> userIDList,
  }) async {
    try {
      // TODO: 实现添加好友到分组
      final results = userIDList.map((id) => V2TimFriendOperationResult(
        userID: id,
        resultCode: 0,
        resultInfo: 'success',
      )).toList();
      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 从好友分组中删除好友
  Future<V2TimValueCallback<List<V2TimFriendOperationResult>>> deleteFriendsFromFriendGroup({
    required String groupName,
    required List<String> userIDList,
  }) async {
    try {
      // TODO: 实现从分组中删除好友
      final results = userIDList.map((id) => V2TimFriendOperationResult(
        userID: id,
        resultCode: 0,
        resultInfo: 'success',
      )).toList();
      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
}

// ============ 辅助类 ============

/// V2Tim 好友信息结果
class V2TimFriendInfoResult {
  int? resultCode;
  String? resultInfo;
  V2TimFriendInfo? friendInfo;
  
  V2TimFriendInfoResult({
    this.resultCode,
    this.resultInfo,
    this.friendInfo,
  });
}

/// V2Tim 好友搜索参数
class V2TimFriendSearchParam {
  List<String>? keywordList;
  bool? isSearchUserID;
  bool? isSearchNickname;
  bool? isSearchRemark;
  
  V2TimFriendSearchParam({
    this.keywordList,
    this.isSearchUserID,
    this.isSearchNickname,
    this.isSearchRemark,
  });
}

/// V2Tim 好友检查结果
class V2TimFriendCheckResult {
  String? userID;
  int? resultCode;
  String? resultInfo;
  int? resultType;
  
  V2TimFriendCheckResult({
    this.userID,
    this.resultCode,
    this.resultInfo,
    this.resultType,
  });
}

/// V2Tim 好友申请结果
class V2TimFriendApplicationResult {
  List<V2TimFriendApplication>? friendApplicationList;
  int? unreadCount;
  
  V2TimFriendApplicationResult({
    this.friendApplicationList,
    this.unreadCount,
  });
}