import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_failure.dart';
import '../../domain/repositories/notice_repository.dart';

part 'notices_controller.g.dart';

/// Holds the notice list and does optimistic read/unread updates with
/// rollback when the (mock) save fails.
@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  /// Ids with a save in flight – protects against double taps.
  final Set<String> _pending = {};
  bool _markingAll = false;

  NoticeRepository get _repo => ref.read(noticeRepositoryProvider);

  @override
  Future<List<Notice>> build() =>
      ref.watch(noticeRepositoryProvider).fetchNotices();

  /// Reloads notices from scratch (shows shimmer skeletons, then transitions to
  /// Data, Empty, or Error state; cancels any stale in-flight load).
  Future<void> retry() async {
    ref.invalidateSelf();
    try {
      await future;
    } catch (_) {
      // Error is captured in `state` as AsyncError for NoticeErrorView.
    }
  }

  /// Pull to refresh: runs a fresh fetch so offline / debug-fail transitions to
  /// the Error state with Retry, and empty responses show the Empty state.
  Future<void> refresh() => retry();

  /// Restores starter unread/read flags immediately for testing rollback/badges.
  Future<void> resetReadState() async {
    final fresh = await _repo.resetReadState();
    state = AsyncData(fresh);
  }

  /// Optimistic mark-as-read. Returns false if the save failed (rolled back).
  Future<bool> markAsRead(String id) => _setReadOptimistic(id, true);

  /// Optimistic mark-as-unread (swipe / undo). Returns false on failure.
  Future<bool> markAsUnread(String id) => _setReadOptimistic(id, false);

  /// Returns null when there was nothing to do (or a call is in flight),
  /// true on success and false when the save failed and was rolled back.
  Future<bool?> markAllAsRead() async {
    final current = state.value;
    if (_markingAll || current == null) return null;
    final ids = current.where((n) => !n.isRead).map((n) => n.id).toSet();
    if (ids.isEmpty) return null;

    _markingAll = true;
    _pending.addAll(ids);
    _apply(ids, true);
    try {
      await _repo.markAllAsRead();
      return true;
    } on NoticeFailure {
      _apply(ids, false);
      return false;
    } finally {
      _pending.removeAll(ids);
      _markingAll = false;
    }
  }

  Future<bool> _setReadOptimistic(String id, bool isRead) async {
    final notice = state.value?.where((n) => n.id == id).firstOrNull;
    if (notice == null || notice.isRead == isRead || _pending.contains(id)) {
      return true;
    }
    _pending.add(id);
    _apply({id}, isRead);
    try {
      isRead ? await _repo.markAsRead(id) : await _repo.markAsUnread(id);
      return true;
    } on NoticeFailure {
      _apply({id}, !isRead); // roll back only this notice
      return false;
    } finally {
      _pending.remove(id);
    }
  }

  void _apply(Set<String> ids, bool isRead) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData([
      for (final n in current)
        ids.contains(n.id) ? n.copyWith(isRead: isRead) : n,
    ]);
  }
}

/// Unread badge count – updates instantly with optimistic changes and clears
/// cleanly while loading or showing an error view.
@riverpod
int unreadNoticeCount(Ref ref) {
  final asyncNotices = ref.watch(noticesControllerProvider);
  if (asyncNotices.isLoading || asyncNotices.hasError) return 0;
  return asyncNotices.value?.where((n) => !n.isRead).length ?? 0;
}
