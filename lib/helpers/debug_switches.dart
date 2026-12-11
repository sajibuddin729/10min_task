import 'package:flutter/foundation.dart';

/// Debug switches used by the mock API. Each one makes only the NEXT call
/// fail (or return empty) once, then turns itself off.
final class DebugSwitches {
  DebugSwitches._();

  static final ValueNotifier<bool> failNextLoad = ValueNotifier(false);
  static final ValueNotifier<bool> failNextSave = ValueNotifier(false);
  static final ValueNotifier<bool> emptyNextLoad = ValueNotifier(false);

  /// Returns the current value and resets it (fail-once behaviour).
  static bool consume(ValueNotifier<bool> flag) {
    final value = flag.value;
    if (value) flag.value = false;
    return value;
  }
}
