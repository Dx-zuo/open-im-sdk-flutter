/// V2Tim 群组管理器 - 提供群组相关功能

import 'dart:async';
import 'dart:convert';
import '../../flutter_openim_sdk.dart';
import '../models_ext/v2_tim_models.dart';
import '../models_ext/v2_tim_callbacks.dart';
import 'openim_api_wrapper.dart';

/// V2TimGroupManager - 群组管理器
class V2TimGroupManager {
  /// 创建群组
  Future<V2TimValueCallback<String>> createGroup({
    required V2TimGroupInfo info,
    List<V2TimGroupMemberFullInfo>? memberList,
  }) async {
    try {
      // 使用 OpenIMApiWrapper 来处理参数转换
      final groupInfo = await OpenIMApiWrapper.createGroup(
        GroupInfo(
          groupID: info.groupID,
          groupName: info.groupName,
          notification: info.notification,
          introduction: info.introduction,
          faceURL: info.faceURL,
          groupType: info.groupType,
          needVerification: info.approveOpt,
        ),
        memberList?.map((m) => GroupMemberRole(
          userID: m.userID,
          roleLevel: m.role,
        )).toList(),
      );
      return V2TimValueCallback.success(groupInfo.groupID ?? '');
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取加入的群组列表
  Future<V2TimValueCallback<List<V2TimGroupInfo>>> getJoinedGroupList() async {
    try {
      final groups = await OpenIM.iMManager.groupManager.getJoinedGroupList();
      return V2TimValueCallback.success(groups);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取群资料
  Future<V2TimValueCallback<List<V2TimGroupInfoResult>>> getGroupsInfo({
    required List<String> groupIDList,
  }) async {
    try {
      final groups = await OpenIM.iMManager.groupManager.getGroupsInfo(
        groupIDList: groupIDList,
      );
      final results = groups.map((g) => V2TimGroupInfoResult(
        resultCode: 0,
        resultMessage: 'success',
        groupInfo: g,
      )).toList();
      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 搜索群资料
  Future<V2TimValueCallback<List<V2TimGroupInfo>>> searchGroups({
    required V2TimGroupSearchParam searchParam,
  }) async {
    try {
      final groups = await OpenIM.iMManager.groupManager.searchGroups(
        keywordList: searchParam.keywordList ?? [],
        isSearchGroupID: searchParam.isSearchGroupID ?? false,
        isSearchGroupName: searchParam.isSearchGroupName ?? true,
      );
      return V2TimValueCallback.success(groups);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 修改群资料
  Future<V2TimCallback> setGroupInfo({
    required V2TimGroupInfo info,
  }) async {
    try {
      await OpenIM.iMManager.groupManager.setGroupInfo(
        GroupInfo(
          groupID: info.groupID,
          groupName: info.groupName,
          notification: info.notification,
          introduction: info.introduction,
          faceURL: info.faceURL,
          needVerification: info.approveOpt,
        ),
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 初始化群属性
  Future<V2TimCallback> initGroupAttributes({
    required String groupID,
    required Map<String, String> attributes,
  }) async {
    try {
      // 使用群的 ex 字段存储属性
      // 获取群信息
      final groupsInfo = await OpenIM.iMManager.groupManager.getGroupsInfo(
        groupIDList: [groupID],
      );
      
      if (groupsInfo.isEmpty) {
        return V2TimCallback.fail(-1, 'Group not found');
      }
      
      final groupInfo = groupsInfo.first;
      
      // 准备 ex 数据结构
      Map<String, dynamic> exData = {};
      if (groupInfo.ex != null && groupInfo.ex!.isNotEmpty) {
        try {
          exData = Map<String, dynamic>.from(jsonDecode(groupInfo.ex!) as Map);
        } catch (e) {
          // 忽略解析错误
        }
      }
      
      // 初始化群属性（覆盖现有属性）
      exData['groupAttributes'] = attributes;
      
      // 更新群信息
      await OpenIM.iMManager.groupManager.setGroupInfo(
        GroupInfo(
          groupID: groupID,
          ex: jsonEncode(exData),
        ),
      );
      
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 设置群属性
  Future<V2TimCallback> setGroupAttributes({
    required String groupID,
    required Map<String, String> attributes,
  }) async {
    try {
      // 使用群的 ex 字段存储属性（合并更新）
      // 获取群信息
      final groupsInfo = await OpenIM.iMManager.groupManager.getGroupsInfo(
        groupIDList: [groupID],
      );
      
      if (groupsInfo.isEmpty) {
        return V2TimCallback.fail(-1, 'Group not found');
      }
      
      final groupInfo = groupsInfo.first;
      
      // 准备 ex 数据结构
      Map<String, dynamic> exData = {};
      if (groupInfo.ex != null && groupInfo.ex!.isNotEmpty) {
        try {
          exData = Map<String, dynamic>.from(jsonDecode(groupInfo.ex!) as Map);
        } catch (e) {
          // 忽略解析错误
        }
      }
      
      // 确保有 groupAttributes 字段
      if (!exData.containsKey('groupAttributes')) {
        exData['groupAttributes'] = {};
      }
      final groupAttrs = Map<String, String>.from(exData['groupAttributes'] as Map);
      
      // 合并新属性
      groupAttrs.addAll(attributes);
      exData['groupAttributes'] = groupAttrs;
      
      // 更新群信息
      await OpenIM.iMManager.groupManager.setGroupInfo(
        GroupInfo(
          groupID: groupID,
          ex: jsonEncode(exData),
        ),
      );
      
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 删除群属性
  Future<V2TimCallback> deleteGroupAttributes({
    required String groupID,
    required List<String> keys,
  }) async {
    try {
      // 从群的 ex 字段删除指定属性
      // 获取群信息
      final groupsInfo = await OpenIM.iMManager.groupManager.getGroupsInfo(
        groupIDList: [groupID],
      );
      
      if (groupsInfo.isEmpty) {
        return V2TimCallback.fail(-1, 'Group not found');
      }
      
      final groupInfo = groupsInfo.first;
      
      // 准备 ex 数据结构
      Map<String, dynamic> exData = {};
      if (groupInfo.ex != null && groupInfo.ex!.isNotEmpty) {
        try {
          exData = Map<String, dynamic>.from(jsonDecode(groupInfo.ex!) as Map);
        } catch (e) {
          // 忽略解析错误
        }
      }
      
      // 删除指定的属性
      if (exData.containsKey('groupAttributes')) {
        final groupAttrs = Map<String, String>.from(exData['groupAttributes'] as Map);
        for (var key in keys) {
          groupAttrs.remove(key);
        }
        exData['groupAttributes'] = groupAttrs;
        
        // 更新群信息
        await OpenIM.iMManager.groupManager.setGroupInfo(
          GroupInfo(
            groupID: groupID,
            ex: jsonEncode(exData),
          ),
        );
      }
      
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取群属性
  Future<V2TimValueCallback<Map<String, String>>> getGroupAttributes({
    required String groupID,
    List<String>? keys,
  }) async {
    try {
      // 从群的 ex 字段获取属性
      // 获取群信息
      final groupsInfo = await OpenIM.iMManager.groupManager.getGroupsInfo(
        groupIDList: [groupID],
      );
      
      if (groupsInfo.isEmpty) {
        return V2TimValueCallback.fail(-1, 'Group not found');
      }
      
      final groupInfo = groupsInfo.first;
      Map<String, String> result = {};
      
      // 解析 ex 字段
      if (groupInfo.ex != null && groupInfo.ex!.isNotEmpty) {
        try {
          final exData = Map<String, dynamic>.from(jsonDecode(groupInfo.ex!) as Map);
          if (exData.containsKey('groupAttributes')) {
            final groupAttrs = Map<String, String>.from(exData['groupAttributes'] as Map);
            
            if (keys != null && keys.isNotEmpty) {
              // 只返回指定的键
              for (var key in keys) {
                if (groupAttrs.containsKey(key)) {
                  result[key] = groupAttrs[key]!;
                }
              }
            } else {
              // 返回所有属性
              result = groupAttrs;
            }
          }
        } catch (e) {
          // 忽略解析错误
        }
      }
      
      return V2TimValueCallback.success(result);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取群在线人数
  Future<V2TimValueCallback<int>> getGroupOnlineMemberCount({
    required String groupID,
  }) async {
    try {
      // TODO: 实现获取群在线人数
      return V2TimValueCallback.success(0);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取群成员列表
  Future<V2TimValueCallback<V2TimGroupMemberInfoResult>> getGroupMemberList({
    required String groupID,
    required int filter,
    required int nextSeq,
  }) async {
    try {
      final members = await OpenIM.iMManager.groupManager.getGroupMemberList(
        groupID: groupID,
        filter: filter,
        offset: nextSeq,
        count: 100,
      );
      return V2TimValueCallback.success(V2TimGroupMemberInfoResult(
        nextSeq: nextSeq + (members.length < 100 ? 0 : 100),
        memberInfoList: members,
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取指定群成员资料
  Future<V2TimValueCallback<List<V2TimGroupMemberFullInfo>>> getGroupMembersInfo({
    required String groupID,
    required List<String> memberList,
  }) async {
    try {
      final members = await OpenIM.iMManager.groupManager.getGroupMembersInfo(
        groupID: groupID,
        userIDList: memberList,
      );
      return V2TimValueCallback.success(members);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 搜索群成员
  Future<V2TimValueCallback<V2TimGroupMemberSearchResult>> searchGroupMembers({
    required V2TimGroupMemberSearchParam param,
  }) async {
    try {
      final members = await OpenIM.iMManager.groupManager.searchGroupMembers(
        groupID: param.groupIDList?.firstOrNull ?? '',
        keywordList: param.keywordList ?? [],
        isSearchUserID: param.isSearchUserID ?? false,
        isSearchMemberNickname: param.isSearchMemberNickname ?? true,
        offset: 0,
        count: 100,
      );
      return V2TimValueCallback.success(V2TimGroupMemberSearchResult(
        groupMemberSearchResultItems: members.map((m) => 
          V2TimGroupMemberSearchResultItem(
            groupID: param.groupIDList?.firstOrNull ?? '',
            memberList: [m],
          )
        ).toList(),
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 修改群成员资料
  Future<V2TimCallback> setGroupMemberInfo({
    required String groupID,
    required String userID,
    String? nameCard,
    Map<String, String>? customInfo,
  }) async {
    try {
      // 使用 SetGroupMemberInfo 类正确调用 API
      // nameCard（群名片）使用 nickname 字段存储
      // customInfo 存储在 ex 字段中
      final groupMemberInfo = SetGroupMemberInfo(
        groupID: groupID,
        userID: userID,
        nickname: nameCard,  // 群名片使用 nickname 字段
        ex: customInfo != null ? jsonEncode(customInfo) : null,
      );
      
      await OpenIM.iMManager.groupManager.setGroupMemberInfo(
        groupMembersInfo: groupMemberInfo,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 禁言群成员
  Future<V2TimCallback> muteGroupMember({
    required String groupID,
    required String userID,
    required int seconds,
  }) async {
    try {
      await OpenIM.iMManager.groupManager.changeGroupMemberMute(
        groupID: groupID,
        userID: userID,
        seconds: seconds,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 邀请用户加群
  Future<V2TimValueCallback<List<V2TimGroupMemberOperationResult>>> inviteUserToGroup({
    required String groupID,
    required List<String> userList,
  }) async {
    try {
      await OpenIM.iMManager.groupManager.inviteUserToGroup(
        groupID: groupID,
        userIDList: userList,
        reason: '',
      );
      final results = userList.map((u) => V2TimGroupMemberOperationResult(
        userID: u,
        result: 0,
      )).toList();
      return V2TimValueCallback.success(results);
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 踢出群成员
  Future<V2TimCallback> kickGroupMember({
    required String groupID,
    required List<String> memberList,
    String? reason,
  }) async {
    try {
      await OpenIM.iMManager.groupManager.kickGroupMember(
        groupID: groupID,
        userIDList: memberList,
        reason: reason ?? '',
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 设置群成员角色
  Future<V2TimCallback> setGroupMemberRole({
    required String groupID,
    required String userID,
    required int role,
  }) async {
    try {
      await OpenIM.iMManager.groupManager.setGroupMemberRoleLevel(
        groupID: groupID,
        userID: userID,
        roleLevel: role,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 标记群成员
  Future<V2TimCallback> markGroupMemberList({
    required String groupID,
    required List<String> memberIDList,
    required int markType,
    required bool enableMark,
  }) async {
    try {
      // TODO: 实现标记群成员
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 转让群主
  Future<V2TimCallback> transferGroupOwner({
    required String groupID,
    required String userID,
  }) async {
    try {
      await OpenIM.iMManager.groupManager.transferGroupOwner(
        groupID: groupID,
        userID: userID,
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取群申请列表
  Future<V2TimValueCallback<V2TimGroupApplicationResult>> getGroupApplicationList() async {
    try {
      final result = await OpenIM.iMManager.groupManager.getGroupApplicationListAsRecipient();
      return V2TimValueCallback.success(V2TimGroupApplicationResult(
        groupApplicationList: result,
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 同意某一条加群申请
  Future<V2TimCallback> acceptGroupApplication({
    required V2TimGroupApplication application,
    String? reason,
  }) async {
    try {
      await OpenIM.iMManager.groupManager.acceptGroupApplication(
        groupID: application.groupID ?? '',
        userID: application.fromUser ?? '',
        handleMsg: reason ?? '',
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 拒绝某一条加群申请
  Future<V2TimCallback> refuseGroupApplication({
    required V2TimGroupApplication application,
    String? reason,
  }) async {
    try {
      await OpenIM.iMManager.groupManager.refuseGroupApplication(
        groupID: application.groupID ?? '',
        userID: application.fromUser ?? '',
        handleMsg: reason ?? '',
      );
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 设置加群申请已读
  Future<V2TimCallback> setGroupApplicationRead() async {
    try {
      // TODO: 实现设置加群申请已读
      return V2TimCallback.success();
    } catch (e) {
      return V2TimCallback.fail(-1, e.toString());
    }
  }
  
  /// 搜索加群申请
  Future<V2TimValueCallback<V2TimGroupApplicationResult>> searchGroupApplication({
    required V2TimGroupApplicationSearchParam searchParam,
  }) async {
    try {
      // TODO: 实现搜索加群申请
      return V2TimValueCallback.success(V2TimGroupApplicationResult(
        groupApplicationList: [],
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  /// 获取直播群在线成员列表
  Future<V2TimValueCallback<V2TimGroupOnlineMemberInfoResult>> getGroupOnlineUserList({
    required String groupID,
    required int count,
    required int nextSeq,
  }) async {
    try {
      // TODO: 实现获取直播群在线成员列表
      return V2TimValueCallback.success(V2TimGroupOnlineMemberInfoResult(
        nextSeq: 0,
        memberList: [],
      ));
    } catch (e) {
      return V2TimValueCallback.fail(-1, e.toString());
    }
  }
  
  // ============ 话题（Topic）功能 - OpenIM 不支持，返回空数据 ============
  
  /// 创建话题
  Future<V2TimValueCallback<String>> createTopicInCommunity({
    required String groupID,
    required V2TimTopicInfo topicInfo,
  }) async {
    // OpenIM 不支持话题功能，返回错误
    return V2TimValueCallback.fail(-1, 'Topic not supported: OpenIM does not support topic feature');
  }
  
  /// 删除话题
  Future<V2TimCallback> deleteTopicFromCommunity({
    required String groupID,
    required List<String> topicIDList,
  }) async {
    // OpenIM 不支持话题功能，返回错误
    return V2TimCallback.fail(-1, 'Topic not supported: OpenIM does not support topic feature');
  }
  
  /// 修改话题信息
  Future<V2TimCallback> setTopicInfo({
    required V2TimTopicInfo topicInfo,
  }) async {
    // OpenIM 不支持话题功能，返回错误
    return V2TimCallback.fail(-1, 'Topic not supported: OpenIM does not support topic feature');
  }
  
  /// 获取话题列表
  Future<V2TimValueCallback<List<V2TimTopicInfoResult>>> getTopicInfoList({
    required String groupID,
    required List<String> topicIDList,
  }) async {
    // OpenIM 不支持话题功能，返回空列表
    return V2TimValueCallback.success([]);
  }
}

// ============ 辅助类 ============

/// V2Tim 群组搜索参数
class V2TimGroupSearchParam {
  List<String>? keywordList;
  bool? isSearchGroupID;
  bool? isSearchGroupName;
  
  V2TimGroupSearchParam({
    this.keywordList,
    this.isSearchGroupID,
    this.isSearchGroupName,
  });
}

/// V2Tim 群成员信息结果
class V2TimGroupMemberInfoResult {
  int? nextSeq;
  List<V2TimGroupMemberFullInfo>? memberInfoList;
  
  V2TimGroupMemberInfoResult({
    this.nextSeq,
    this.memberInfoList,
  });
}

/// V2Tim 群成员搜索参数
class V2TimGroupMemberSearchParam {
  List<String>? groupIDList;
  List<String>? keywordList;
  bool? isSearchUserID;
  bool? isSearchNickName;
  bool? isSearchRemark;
  bool? isSearchNameCard;
  bool? isSearchMemberNickname;
  
  V2TimGroupMemberSearchParam({
    this.groupIDList,
    this.keywordList,
    this.isSearchUserID,
    this.isSearchNickName,
    this.isSearchRemark,
    this.isSearchNameCard,
    this.isSearchMemberNickname,
  });
}

/// V2Tim 群成员搜索结果
class V2TimGroupMemberSearchResult {
  List<V2TimGroupMemberSearchResultItem>? groupMemberSearchResultItems;
  
  V2TimGroupMemberSearchResult({
    this.groupMemberSearchResultItems,
  });
}

/// V2Tim 群成员搜索结果项
class V2TimGroupMemberSearchResultItem {
  String? groupID;
  List<V2TimGroupMemberFullInfo>? memberList;
  
  V2TimGroupMemberSearchResultItem({
    this.groupID,
    this.memberList,
  });
}

/// V2Tim 群成员操作结果
class V2TimGroupMemberOperationResult {
  String? userID;
  int? result;
  
  V2TimGroupMemberOperationResult({
    this.userID,
    this.result,
  });
}

/// V2Tim 群申请结果
class V2TimGroupApplicationResult {
  List<V2TimGroupApplication>? groupApplicationList;
  int? unreadCount;
  
  V2TimGroupApplicationResult({
    this.groupApplicationList,
    this.unreadCount,
  });
}

/// V2Tim 群申请搜索参数
class V2TimGroupApplicationSearchParam {
  String? groupID;
  
  V2TimGroupApplicationSearchParam({
    this.groupID,
  });
}

/// V2Tim 群在线成员信息结果
class V2TimGroupOnlineMemberInfoResult {
  int? nextSeq;
  List<V2TimGroupMemberFullInfo>? memberList;
  
  V2TimGroupOnlineMemberInfoResult({
    this.nextSeq,
    this.memberList,
  });
}

// ============ 话题（Topic）相关类 ============

/// V2Tim 话题信息结果
class V2TimTopicInfoResult {
  int? errorCode;
  String? errorMessage;
  V2TimTopicInfo? topicInfo;
  
  V2TimTopicInfoResult({
    this.errorCode,
    this.errorMessage,
    this.topicInfo,
  });
}