import 'package:flutter/foundation.dart';

/// Debug switches used by the mock API. Each one makes only the NEXT call
/// fail (or return empty) once, then turns itself off.
final class DebugSwitches {
  DebugSwitches._();

  static final ValueNotifier<bool> failNextLoad = ValueNotifier(false);
  static final ValueNotifier<bool> failNextSave = ValueNotifier(false);
  static final ValueNotifier<bool> emptyNextLoad = ValueNotifier(false);

  /// True when switching back to the Notices screen should immediately run a
  /// fresh load to demonstrate the armed Error or Empty state.
  static bool get hasPendingLoadOverride =>
      failNextLoad.value || emptyNextLoad.value;

  static void setFailNextLoad(bool enabled) {
    failNextLoad.value = enabled;
    if (enabled) emptyNextLoad.value = false;
  }

  static void setEmptyNextLoad(bool enabled) {
    emptyNextLoad.value = enabled;
    if (enabled) failNextLoad.value = false;
  }

  /// Returns the current value and resets it (fail-once behaviour).
  static bool consume(ValueNotifier<bool> flag) {
    final value = flag.value;
    if (value) flag.value = false;
    return value;
  }
}
