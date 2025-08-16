/// Message Send Status
class MessageStatus {
  /// Sending
  static const MSG_STATUS_SENDING = 1;

  /// Successfully sent
  static const V2TIM_MSG_STATUS_SEND_SUCC = 2;

  /// Send failed
  static const V2TIM_MSG_STATUS_SEND_FAIL = 3;

  /// Already deleted
  static const V2TIM_MSG_STATUS_HAS_DELETED = 4;

  /// Local message imported
  static const V2TIM_MSG_STATUS_LOCAL_IMPORTED = 5;

  /// Local message revoked
  static const V2TIM_MSG_STATUS_LOCAL_REVOKED = 6;
}
//   static const int V2TIM_MSG_STATUS_SENDING = 1;
//   static const int V2TIM_MSG_STATUS_SEND_SUCC = 2;
//   static const int V2TIM_MSG_STATUS_SEND_FAIL = 3;
//   static const int V2TIM_MSG_STATUS_HAS_DELETED = 4;
//   static const int V2TIM_MSG_STATUS_LOCAL_IMPORTED = 5;
//   static const int V2TIM_MSG_STATUS_LOCAL_REVOKED = 6;

enum GetHistoryViewType {
  history(0),
  search(1);

  final int rawValue;

  const GetHistoryViewType(this.rawValue);
}
