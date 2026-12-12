// ignore_for_file: constant_identifier_names

import '../constants/app_constants.dart';

const String url = kMockBaseUrl;

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = 'Accept';
  static const ACCEPT_TYPE = 'application/json';
  static const CONTENT_TYPE = 'content-Type';
}

final class Endpoints {
  Endpoints._();
  static String notices() => '/notices';
  static String markRead(String id) => '/notices/$id/read';
  static String markUnread(String id) => '/notices/$id/unread';
  static String readAll() => '/notices/read-all';
  static String resetNotices() => '/notices/reset';
}
