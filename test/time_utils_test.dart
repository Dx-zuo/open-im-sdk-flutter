import 'package:flutter_test/flutter_test.dart';

// 复制 TimeUtils 类到测试文件中进行测试
class TimeUtils {
  static String formatConversationTime(int timestamp) {
    if (timestamp == 0) return '';

    final messageTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final messageDate =
        DateTime(messageTime.year, messageTime.month, messageTime.day);

    if (messageDate == today) {
      return _formatTime(messageTime);
    } else if (messageDate == yesterday) {
      return '昨天';
    } else if (now.difference(messageTime).inDays < 7) {
      return _getWeekday(messageTime.weekday);
    } else if (messageTime.year == now.year) {
      return '${messageTime.month}/${messageTime.day}';
    } else {
      return '${messageTime.year}/${messageTime.month}/${messageTime.day}';
    }
  }

  static String formatDetailTime(int timestamp) {
    if (timestamp == 0) return '';

    final messageTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final messageDate =
        DateTime(messageTime.year, messageTime.month, messageTime.day);

    if (messageDate == today) {
      return '今天 ${_formatTime(messageTime)}';
    } else if (messageDate == yesterday) {
      return '昨天 ${_formatTime(messageTime)}';
    } else if (now.difference(messageTime).inDays < 7) {
      return '${_getWeekday(messageTime.weekday)} ${_formatTime(messageTime)}';
    } else if (messageTime.year == now.year) {
      return '${messageTime.month}/${messageTime.day} ${_formatTime(messageTime)}';
    } else {
      return '${messageTime.year}/${messageTime.month}/${messageTime.day} ${_formatTime(messageTime)}';
    }
  }

  static String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  static String _getWeekday(int weekday) {
    const weekdays = ['', '周一', '周二', '周三', '周四', '周五', '周六', '周日'];
    return weekdays[weekday];
  }

  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  static String getRelativeTime(int timestamp) {
    if (timestamp == 0) return '';

    final messageTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final now = DateTime.now();
    final difference = now.difference(messageTime);

    if (difference.inMinutes < 1) {
      return '刚刚';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}分钟前';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}小时前';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}天前';
    } else {
      return formatConversationTime(timestamp);
    }
  }
}

void main() {
  group('TimeUtils', () {
    group('formatConversationTime', () {
      test('should return empty string for zero timestamp', () {
        expect(TimeUtils.formatConversationTime(0), '');
      });

      test('should format today time correctly', () {
        final now = DateTime.now();
        final todayTimestamp = DateTime(now.year, now.month, now.day, 15, 30)
            .millisecondsSinceEpoch;
        final result = TimeUtils.formatConversationTime(todayTimestamp);
        expect(result, '15:30');
      });

      test('should format yesterday correctly', () {
        final now = DateTime.now();
        final yesterday = now.subtract(const Duration(days: 1));
        final yesterdayTimestamp =
            DateTime(yesterday.year, yesterday.month, yesterday.day, 10, 0)
                .millisecondsSinceEpoch;
        final result = TimeUtils.formatConversationTime(yesterdayTimestamp);
        expect(result, '昨天');
      });

      test('should format weekday correctly for dates within a week', () {
        final now = DateTime.now();
        // 3 days ago
        final threeDaysAgo = now.subtract(const Duration(days: 3));
        final timestamp =
            DateTime(threeDaysAgo.year, threeDaysAgo.month, threeDaysAgo.day)
                .millisecondsSinceEpoch;
        final result = TimeUtils.formatConversationTime(timestamp);
        final expectedWeekday = _getExpectedWeekday(threeDaysAgo.weekday);
        expect(result, expectedWeekday);
      });

      test('should format current year date correctly', () {
        final now = DateTime.now();
        // 确保测试日期在同一年
        final testMonth = now.month > 2 ? now.month - 2 : 10;
        final testYear = now.month > 2 ? now.year : now.year - 1;
        if (testYear == now.year) {
          final twoMonthsAgo = DateTime(testYear, testMonth, 15);
          final timestamp = twoMonthsAgo.millisecondsSinceEpoch;
          final result = TimeUtils.formatConversationTime(timestamp);
          expect(result, '${twoMonthsAgo.month}/${twoMonthsAgo.day}');
        }
      });

      test('should format previous year date correctly', () {
        final now = DateTime.now();
        final lastYear = DateTime(now.year - 1, 12, 25);
        final timestamp = lastYear.millisecondsSinceEpoch;
        final result = TimeUtils.formatConversationTime(timestamp);
        expect(result, '${lastYear.year}/${lastYear.month}/${lastYear.day}');
      });
    });

    group('formatDetailTime', () {
      test('should return empty string for zero timestamp', () {
        expect(TimeUtils.formatDetailTime(0), '');
      });

      test('should format today detail time correctly', () {
        final now = DateTime.now();
        final todayTimestamp = DateTime(now.year, now.month, now.day, 15, 30)
            .millisecondsSinceEpoch;
        final result = TimeUtils.formatDetailTime(todayTimestamp);
        expect(result, '今天 15:30');
      });

      test('should format yesterday detail time correctly', () {
        final now = DateTime.now();
        final yesterday = now.subtract(const Duration(days: 1));
        final yesterdayTimestamp =
            DateTime(yesterday.year, yesterday.month, yesterday.day, 10, 0)
                .millisecondsSinceEpoch;
        final result = TimeUtils.formatDetailTime(yesterdayTimestamp);
        expect(result, '昨天 10:00');
      });

      test('should format weekday detail time correctly', () {
        final now = DateTime.now();
        // 3 days ago
        final threeDaysAgo = now.subtract(const Duration(days: 3));
        final timestamp = DateTime(
                threeDaysAgo.year, threeDaysAgo.month, threeDaysAgo.day, 14, 25)
            .millisecondsSinceEpoch;
        final result = TimeUtils.formatDetailTime(timestamp);
        final expectedWeekday = _getExpectedWeekday(threeDaysAgo.weekday);
        expect(result, '$expectedWeekday 14:25');
      });

      test('should format current year detail time correctly', () {
        final now = DateTime.now();
        // 确保测试日期在同一年
        final testMonth = now.month > 2 ? now.month - 2 : 10;
        final testYear = now.month > 2 ? now.year : now.year - 1;
        if (testYear == now.year) {
          final twoMonthsAgo = DateTime(testYear, testMonth, 15, 9, 5);
          final timestamp = twoMonthsAgo.millisecondsSinceEpoch;
          final result = TimeUtils.formatDetailTime(timestamp);
          expect(result, '${twoMonthsAgo.month}/${twoMonthsAgo.day} 09:05');
        }
      });

      test('should format previous year detail time correctly', () {
        final now = DateTime.now();
        final lastYear = DateTime(now.year - 1, 12, 25, 23, 59);
        final timestamp = lastYear.millisecondsSinceEpoch;
        final result = TimeUtils.formatDetailTime(timestamp);
        expect(
            result, '${lastYear.year}/${lastYear.month}/${lastYear.day} 23:59');
      });
    });

    group('isSameDay', () {
      test('should return true for same day', () {
        final date1 = DateTime(2024, 1, 15, 10, 30);
        final date2 = DateTime(2024, 1, 15, 22, 45);
        expect(TimeUtils.isSameDay(date1, date2), true);
      });

      test('should return false for different days', () {
        final date1 = DateTime(2024, 1, 15);
        final date2 = DateTime(2024, 1, 16);
        expect(TimeUtils.isSameDay(date1, date2), false);
      });

      test('should return false for different months', () {
        final date1 = DateTime(2024, 1, 15);
        final date2 = DateTime(2024, 2, 15);
        expect(TimeUtils.isSameDay(date1, date2), false);
      });

      test('should return false for different years', () {
        final date1 = DateTime(2024, 1, 15);
        final date2 = DateTime(2025, 1, 15);
        expect(TimeUtils.isSameDay(date1, date2), false);
      });
    });

    group('getRelativeTime', () {
      test('should return empty string for zero timestamp', () {
        expect(TimeUtils.getRelativeTime(0), '');
      });

      test('should return "刚刚" for less than 1 minute', () {
        final now = DateTime.now();
        final thirtySecondsAgo = now.subtract(const Duration(seconds: 30));
        final result =
            TimeUtils.getRelativeTime(thirtySecondsAgo.millisecondsSinceEpoch);
        expect(result, '刚刚');
      });

      test('should return minutes ago for less than 1 hour', () {
        final now = DateTime.now();
        final thirtyMinutesAgo = now.subtract(const Duration(minutes: 30));
        final result =
            TimeUtils.getRelativeTime(thirtyMinutesAgo.millisecondsSinceEpoch);
        expect(result, '30分钟前');
      });

      test('should return hours ago for less than 24 hours', () {
        final now = DateTime.now();
        final fiveHoursAgo = now.subtract(const Duration(hours: 5));
        final result =
            TimeUtils.getRelativeTime(fiveHoursAgo.millisecondsSinceEpoch);
        expect(result, '5小时前');
      });

      test('should return days ago for less than 7 days', () {
        final now = DateTime.now();
        final threeDaysAgo = now.subtract(const Duration(days: 3));
        final result =
            TimeUtils.getRelativeTime(threeDaysAgo.millisecondsSinceEpoch);
        expect(result, '3天前');
      });

      test('should use formatConversationTime for 7 days or more', () {
        final now = DateTime.now();
        final tenDaysAgo = now.subtract(const Duration(days: 10));
        final timestamp = tenDaysAgo.millisecondsSinceEpoch;
        final result = TimeUtils.getRelativeTime(timestamp);
        final expected = TimeUtils.formatConversationTime(timestamp);
        expect(result, expected);
      });
    });

    group('Edge cases', () {
      test('should handle midnight correctly', () {
        final midnight = DateTime(2024, 1, 15, 0, 0);
        final timestamp = midnight.millisecondsSinceEpoch;
        final result = TimeUtils.formatDetailTime(timestamp);
        expect(result.contains('00:00'), true);
      });

      test('should handle single digit hours and minutes correctly', () {
        final earlyMorning = DateTime(2024, 1, 15, 9, 5);
        final timestamp = earlyMorning.millisecondsSinceEpoch;
        final result = TimeUtils.formatDetailTime(timestamp);
        expect(result.contains('09:05'), true);
      });

      test('should handle leap year correctly', () {
        final leapDay = DateTime(2024, 2, 29);
        final timestamp = leapDay.millisecondsSinceEpoch;
        final result = TimeUtils.formatConversationTime(timestamp);
        // Should not throw exception and format correctly
        expect(result.contains('2/29'), true);
      });
    });
  });
}

// Helper function to get expected weekday string
String _getExpectedWeekday(int weekday) {
  const weekdays = ['', '周一', '周二', '周三', '周四', '周五', '周六', '周日'];
  return weekdays[weekday];
}
