import 'package:dio/dio.dart';

import '../../../../networks/endpoints.dart';
import '../models/notice_dto.dart';

/// Talks to the Notice API through Dio (answered by the mock adapter).
class NoticeRemoteDataSource {
  NoticeRemoteDataSource(this._dio);
  final Dio _dio;

  Future<NoticesResponseDto> getNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      Endpoints.notices(),
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    return NoticesResponseDto.fromJson(response.data!);
  }

  Future<void> markRead(String id) => _dio.post<void>(Endpoints.markRead(id));

  Future<void> markUnread(String id) =>
      _dio.post<void>(Endpoints.markUnread(id));

  Future<int> readAll() async {
    final response = await _dio.post<Map<String, dynamic>>(Endpoints.readAll());
    return (response.data?['updated'] as num?)?.toInt() ?? 0;
  }

  Future<NoticesResponseDto> resetNotices() async {
    final response = await _dio.post<Map<String, dynamic>>(
      Endpoints.resetNotices(),
    );
    return NoticesResponseDto.fromJson(response.data!);
  }
}
