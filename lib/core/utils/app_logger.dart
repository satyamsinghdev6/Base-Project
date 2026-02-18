import 'package:flutter/foundation.dart';

class AppLogger {
  void info(String message) {
    debugPrint("🟢 INFO: $message");
  }

  void error(String message) {
    debugPrint("🔴 ERROR: $message");
  }

  void warning(String message) {
    debugPrint("🟡 WARNING: $message");
  }
}
