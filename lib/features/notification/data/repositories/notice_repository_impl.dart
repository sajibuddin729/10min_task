import 'package:dio/dio.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_failure.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/notice_remote_data_source.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._remote);
  final NoticeRemoteDataSource _remote;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) =>
      _guard(() async {
        final response = await _remote.getNotices(unreadOnly: unreadOnly);
        final serverTime =
            DateTime.tryParse(response.serverTime) ?? DateTime.now();
        return response.notices.map((dto) => dto.toEntity(serverTime)).toList()
          ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
      });

  @override
  Future<void> markAsRead(String id) => _guard(() => _remote.markRead(id));

  @override
  Future<void> markAsUnread(String id) => _guard(() => _remote.markUnread(id));

  @override
  Future<int> markAllAsRead() => _guard(_remote.readAll);

  @override
  Future<List<Notice>> resetReadState() => _guard(() async {
    final response = await _remote.resetNotices();
    final serverTime = DateTime.tryParse(response.serverTime) ?? DateTime.now();
    return response.notices.map((dto) => dto.toEntity(serverTime)).toList()
      ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
  });

  /// Maps every low level error to a [NoticeFailure] so the UI never sees raw
  /// Dio/parsing errors.
  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw NoticeFailure(e.message ?? e.type.name);
    } catch (e) {
      throw NoticeFailure(e.toString());
    }
  }
}
