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
/// POST /notices/reset           -> 200 `{ reset: true }` (debug helper)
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
    final path = options.uri.path;

    // Reset helper executes immediately without consuming debug failure switches.
    if (!isGet && path == '/notices/reset') {
      await _storage.clearReadFlags();
      _notices = null;
      final fresh = await _load();
      return _json({
        'server_time': DateTime.now().toIso8601String(),
        'notices': fresh,
      });
    }

    // Consume fail-once switches up front so overlapping calls cannot race.
    final shouldFailLoad =
        isGet &&
        path == '/notices' &&
        DebugSwitches.consume(DebugSwitches.failNextLoad);
    final shouldReturnEmpty =
        isGet &&
        path == '/notices' &&
        !shouldFailLoad &&
        DebugSwitches.consume(DebugSwitches.emptyNextLoad);
    final shouldFailSave =
        !isGet && DebugSwitches.consume(DebugSwitches.failNextSave);

    await Future<void>.delayed(isGet ? kMockLoadDelay : kMockSaveDelay);
    await _ensureOnline(options);

    if (shouldFailLoad) {
      return _error(500, 'Mock load failure');
    }
    if (shouldFailSave) {
      return _error(500, 'Mock save failure');
    }

    final notices = await _load();

    if (isGet && path == '/notices') {
      final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
      // To see the empty state manually in code, you can also replace `notices`
      // below with `<Map<String, dynamic>>[]`.
      final list = shouldReturnEmpty
          ? <Map<String, dynamic>>[]
          : (unreadOnly
                ? notices.where((n) => n['is_read'] != true).toList()
                : notices);
      return _json({
        'server_time': DateTime.now().toIso8601String(),
        'notices': list,
      });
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
