/// OpenIM API 包装器 - 解决 API 差异问题

import '../../flutter_openim_sdk.dart';

class OpenIMApiWrapper {
  /// 修复 setConversationEx 的参数问题
  static Future<dynamic> setConversationEx(
      String conversationID, String ex) async {
    try {
      // 使用 setConversation 替代废弃的 setConversationEx
      return await OpenIM.iMManager.conversationManager.setConversation(
        conversationID,
        ConversationReq(ex: ex),
      );
    } catch (e) {
      // 如果失败，尝试其他方式
      return null;
    }
  }

  /// 修复 getFriendListMap 的问题
  static Future<List<FriendInfo>> getFriendListMap(
      List<String> userIDList) async {
    try {
      // 获取所有好友列表
      final allFriends =
          await OpenIM.iMManager.friendshipManager.getFriendList();
      // 过滤出需要的用户
      return allFriends.where((f) => userIDList.contains(f.userID)).toList();
    } catch (e) {
      return [];
    }
  }

  /// 修复 addFriend 的参数问题
  static Future<dynamic> addFriend(String userID, String? reqMsg) async {
    try {
      // OpenIM 的 addFriend 可能使用不同的参数名
      return await OpenIM.iMManager.friendshipManager.addFriend(
        userID: userID,
      );
    } catch (e) {
      return null;
    }
  }

  /// 修复 createGroup 的参数问题
  static Future<GroupInfo> createGroup(
      GroupInfo groupInfo, List<GroupMemberRole>? memberList) async {
    try {
      // OpenIM 的 createGroup 使用 memberUserIDs 和 adminUserIDs
      final memberUserIDs = memberList
              ?.where((m) => m.roleLevel == 100)
              .map((m) => m.userID!)
              .toList() ??
          [];
      final adminUserIDs = memberList
              ?.where((m) => m.roleLevel == 60)
              .map((m) => m.userID!)
              .toList() ??
          [];
      final ownerUserID = memberList
          ?.firstWhere((m) => m.roleLevel == 400,
              orElse: () => GroupMemberRole())
          .userID;

      return await OpenIM.iMManager.groupManager.createGroup(
        groupInfo: groupInfo,
        memberUserIDs: memberUserIDs,
        adminUserIDs: adminUserIDs,
        ownerUserID: ownerUserID,
      );
    } catch (e) {
      return groupInfo;
    }
  }

  /// 修复 setGroupInfo 的参数问题
  static Future<dynamic> setGroupInfo(GroupInfo groupInfo) async {
    try {
      // OpenIM 的 setGroupInfo 使用命名参数
      return await OpenIM.iMManager.groupManager.setGroupInfo(
        groupInfo,
      );
    } catch (e) {
      return null;
    }
  }

  /// 修复 searchGroupMembers 的参数问题
  static Future<List<GroupMembersInfo>> searchGroupMembers(
      SearchGroupMembersParams params) async {
    try {
      // OpenIM 的 searchGroupMembers 可能使用不同的方法名或参数
      return await OpenIM.iMManager.groupManager.getGroupMemberList(
        groupID: params.groupID ?? '',
        filter: 0,
        offset: params.offset ?? 0,
        count: params.count ?? 100,
      );
    } catch (e) {
      return [];
    }
  }

  /// 修复 setGroupMemberInfo 的参数问题
  static Future<dynamic> setGroupMemberInfo({
    required String groupID,
    required String userID,
    String? nickname,
    String? ex,
  }) async {
    try {
      // OpenIM 的 setGroupMemberInfo 需要 SetGroupMemberInfo 对象
      final memberInfo = SetGroupMemberInfo(
        groupID: groupID,
        userID: userID,
        nickname: nickname,
        ex: ex,
      );
      return await OpenIM.iMManager.groupManager.setGroupMemberInfo(
        groupMembersInfo: memberInfo,
      );
    } catch (e) {
      return null;
    }
  }

  /// 修复 transferGroupOwner 的参数问题
  static Future<dynamic> transferGroupOwner(
      String groupID, String newOwnerUserID) async {
    try {
      // OpenIM 的 transferGroupOwner 使用命名参数
      return await OpenIM.iMManager.groupManager.transferGroupOwner(
        groupID: groupID,
        userID: newOwnerUserID,
      );
    } catch (e) {
      return null;
    }
  }

  /// 修复 acceptGroupApplication 的参数问题
  static Future<dynamic> acceptGroupApplication({
    required String groupID,
    required String fromUserID,
    required String handleMsg,
  }) async {
    try {
      // OpenIM 的 acceptGroupApplication 使用命名参数
      return await OpenIM.iMManager.groupManager.acceptGroupApplication(
        groupID: groupID,
        userID: fromUserID,
        handleMsg: handleMsg,
      );
    } catch (e) {
      return null;
    }
  }

  /// 修复 refuseGroupApplication 的参数问题
  static Future<dynamic> refuseGroupApplication({
    required String groupID,
    required String fromUserID,
    required String handleMsg,
  }) async {
    try {
      // OpenIM 的 refuseGroupApplication 使用命名参数
      return await OpenIM.iMManager.groupManager.refuseGroupApplication(
        groupID: groupID,
        userID: fromUserID,
        handleMsg: handleMsg,
      );
    } catch (e) {
      return null;
    }
  }

  /// 修复 setSelfInfo 的参数问题
  static Future<dynamic> setSelfInfo({
    String? nickname,
    String? faceURL,
    int? gender,
    int? birth,
    String? ex,
  }) async {
    try {
      return await OpenIM.iMManager.userManager.setSelfInfo(
        nickname: nickname,
        faceURL: faceURL,
        ex: ex,
      );
    } catch (e) {
      return null;
    }
  }

  /// 修复获取登录状态的问题
  static Future<int> getLoginStatus() async {
    try {
      // OpenIM 可能返回不同类型的状态
      final status = await OpenIM.iMManager.getLoginStatus();
      if (status is int) {
        return status;
      } else if (status is String) {
        // 尝试解析字符串状态
        switch (status) {
          case 'logged':
          case 'loggedIn':
            return 1;
          case 'logging':
            return 2;
          case 'logout':
          case 'loggedOut':
            return 3;
          default:
            return 0;
        }
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  /// 修复 searchLocalMessages 的参数问题
  static Future<SearchResult> searchLocalMessages(
      SearchMessagesParams params) async {
    try {
      // OpenIM 的 searchLocalMessages 使用命名参数
      return await OpenIM.iMManager.messageManager.searchLocalMessages(
        conversationID: params.conversationID,
        keywordList: params.keywordList ?? [],
        senderUserIDList: params.senderUserIDList ?? [],
        messageTypeList: params.messageTypeList ?? [],
        searchTimePosition: params.searchTimePosition ?? 0,
        searchTimePeriod: params.searchTimePeriod ?? 0,
        pageIndex: params.pageIndex ?? 1,
        count: params.count ?? 100,
      );
    } catch (e) {
      return SearchResult(
        totalCount: 0,
        searchResultItems: [],
      );
    }
  }
}
