import 'package:flutter/foundation.dart';

class AppLogger {
  static void d(String tag, dynamic message) {
    if (kDebugMode) debugPrint('[$tag] $message');
  }

  static void e(String tag, dynamic message) {
    if (kDebugMode) debugPrint('[$tag][ERROR] $message');
  }
}
