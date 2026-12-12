import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../../constants/app_constants.dart';
import '../../../../helpers/debug_switches.dart';
import 'notice_local_storage.dart';

/// Dio mock adapter: answers the Notice API from the local JSON file.
///
/// GET  /notices                 -> 200 { server_time, notices: [...] }
/// GET  /notices?filter=unread   -> 200 same shape, only is_read == false
/// POST /notices/{id}/read       -> 200 { id, is_read: true }
/// POST /notices/{id}/unread     -> 200 { id, is_read: false } (swipe undo)
/// POST /notices/read-all        -> 200 `{ updated: <count> }`
///
/// Read flags live in memory (next GET returns the new state) and are also
/// saved to local storage so they survive an app restart.
class NoticeMockAdapter implements HttpClientAdapter {
  NoticeMockAdapter(this._storage, {Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final NoticeLocalStorage _storage;
  final Connectivity _connectivity;
  List<Map<String, dynamic>>? _notices;

  static final _readPath = RegExp(r'^/notices/([^/]+)/(read|unread)$');

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isGet = options.method.toUpperCase() == 'GET';
    await Future<void>.delayed(isGet ? kMockLoadDelay : kMockSaveDelay);
    await _ensureOnline(options);

    final notices = await _load();
    final path = options.uri.path;

    if (isGet && path == '/notices') {
      if (DebugSwitches.consume(DebugSwitches.failNextLoad)) {
        return _error(500, 'Mock load failure');
      }
      final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
      // To see the empty state you can also comment out the `notices` list
      // below and return `<Map<String, dynamic>>[]` instead.
      var list = unreadOnly
          ? notices.where((n) => n['is_read'] != true).toList()
          : notices;
      if (DebugSwitches.consume(DebugSwitches.emptyNextLoad)) list = [];
      return _json({
        'server_time': DateTime.now().toIso8601String(),
        'notices': list,
      });
    }

    if (!isGet && DebugSwitches.consume(DebugSwitches.failNextSave)) {
      return _error(500, 'Mock save failure');
    }

    if (!isGet && path == '/notices/read-all') {
      var updated = 0;
      for (final n in notices) {
        if (n['is_read'] != true) {
          n['is_read'] = true;
          updated++;
        }
      }
      await _persist(notices);
      return _json({'updated': updated});
    }

    final match = _readPath.firstMatch(path);
    if (!isGet && match != null) {
      final id = match.group(1)!;
      final isRead = match.group(2) == 'read';
      final notice = notices.where((n) => n['id'] == id).firstOrNull;
      if (notice == null) return _error(404, 'Notice not found');
      notice['is_read'] = isRead;
      await _persist(notices);
      return _json({'id': id, 'is_read': isRead});
    }

    return _error(404, 'Unknown endpoint');
  }

  Future<List<Map<String, dynamic>>> _load() async {
    if (_notices != null) return _notices!;
    final raw = await rootBundle.loadString(kNoticesJsonPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final saved = _storage.readFlags();
    _notices = (decoded['notices'] as List).map((e) {
      final map = Map<String, dynamic>.from(e as Map);
      final id = map['id'] as String;
      if (saved.containsKey(id)) map['is_read'] = saved[id];
      return map;
    }).toList();
    return _notices!;
  }

  Future<void> _persist(List<Map<String, dynamic>> notices) =>
      _storage.saveReadFlags({
        for (final n in notices) n['id'] as String: n['is_read'] == true,
      });

  Future<void> _ensureOnline(RequestOptions options) async {
    final results = await _connectivity.checkConnectivity();
    if (results.isEmpty || results.every((r) => r == ConnectivityResult.none)) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );
    }
  }

  ResponseBody _json(Object body, [int status = 200]) =>
      ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  ResponseBody _error(int status, String message) =>
      _json({'message': message}, status);

  @override
  void close({bool force = false}) {}
}
