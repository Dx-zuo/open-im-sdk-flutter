# OpenIM SDK API 兼容性修复方案

## 主要问题分析

经过分析，发现以下主要问题：

### 1. createGroup API 差异
- **期望**: `memberList` 参数接收 `List<GroupMemberRole>`
- **实际**: OpenIM 使用 `memberUserIDs` 和 `adminUserIDs` 分别接收用户ID列表
- **解决方案**: 需要修改 wrapper 来转换参数

### 2. setGroupInfo API 差异  
- **期望**: 使用命名参数 `groupInfo:`
- **实际**: 第一个位置参数直接接收 GroupInfo
- **解决方案**: 修改调用方式

### 3. searchGroupMembers API 差异
- **期望**: 使用 `searchParams` 命名参数
- **实际**: 需要确认实际 API 签名
- **解决方案**: 根据实际API调整

### 4. transferGroupOwner API 差异
- **期望**: 使用 `newOwnerUserID` 参数
- **实际**: 使用 `userID` 参数
- **解决方案**: 参数名映射

### 5. acceptGroupApplication/refuseGroupApplication API 差异
- **期望**: 使用 `fromUserID` 参数
- **实际**: 使用 `userID` 参数
- **解决方案**: 参数名映射

### 6. setSelfInfo API 差异
- **期望**: 使用命名参数 `userInfo:`
- **实际**: 需要确认实际签名
- **解决方案**: 调整调用方式

### 7. searchLocalMessages API 差异
- **期望**: SearchParams 类
- **实际**: 需要使用正确的参数类
- **解决方案**: 使用正确的搜索参数类

### 8. UserInfo 缺少 gender 字段
- **问题**: OpenIM 的 UserInfo 没有 gender 字段
- **解决方案**: 将 gender 存储在 ex 字段中

### 9. setSelfStatus 方法不存在
- **问题**: OpenIM 不支持 setSelfStatus
- **解决方案**: 使用 setSelfInfo 替代，将状态存储在 ex 字段

### 10. reSendMessage 方法名错误
- **期望**: reSendMessage
- **实际**: 可能是 resendMessage 或其他
- **解决方案**: 使用正确的方法名

## 修复步骤

1. 修复 openim_api_wrapper.dart 中的所有 API 调用
2. 修复 v2_tim_group_manager.dart 中的群组相关调用
3. 修复 v2_tim_manager.dart 中的用户相关调用
4. 修复 v2_tim_message_manager.dart 中的消息相关调用
5. 确保所有参数类型和名称正确匹配