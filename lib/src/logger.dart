import 'dart:developer';

/// IMLog.debug full log
class Logger {
  // Sample of abstract logging function
  static void debug(String text) {
    log('** $text', name: 'flutter_openim_sdk');
  }
}
