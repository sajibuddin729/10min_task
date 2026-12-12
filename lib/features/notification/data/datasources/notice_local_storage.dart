import 'package:get_storage/get_storage.dart';

import '../../../../constants/app_constants.dart';

/// Persists read flags (`{ id: isRead }`) so they survive an app restart.
class NoticeLocalStorage {
  NoticeLocalStorage(this._box);
  final GetStorage _box;

  Map<String, bool> readFlags() {
    final raw = _box.read<Map>(kKeyNoticeReadFlags);
    if (raw == null) return {};
    return raw.map((key, value) => MapEntry(key.toString(), value == true));
  }

  Future<void> saveReadFlags(Map<String, bool> flags) =>
      _box.write(kKeyNoticeReadFlags, flags);

  Future<void> clearReadFlags() => _box.remove(kKeyNoticeReadFlags);
}
