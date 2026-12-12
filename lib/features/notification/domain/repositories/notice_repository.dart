import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../entities/notice.dart';

part 'notice_repository.g.dart';

/// Contract the presentation layer depends on. The data layer implements it
/// and `main.dart` (composition root) injects it with a provider override,
/// so screens never import the data layer.
abstract interface class NoticeRepository {
  /// Throws `NoticeFailure` when the fetch fails.
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  /// Throws `NoticeFailure` when the save fails.
  Future<void> markAsRead(String id);

  /// Throws `NoticeFailure` when the save fails.
  Future<void> markAsUnread(String id);

  /// Returns how many notices were updated. Throws `NoticeFailure` on failure.
  Future<int> markAllAsRead();

  /// Restores default read/unread flags from the starter JSON (debug helper).
  Future<List<Notice>> resetReadState();
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) =>
    throw UnimplementedError('Override noticeRepositoryProvider in main.dart');
