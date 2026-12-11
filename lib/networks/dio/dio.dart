import 'package:dio/dio.dart';

import '../endpoints.dart';

/// Builds the app Dio client. Pass a custom [adapter] (e.g. the mock adapter)
/// to answer requests without a real server.
Dio buildDio({HttpClientAdapter? adapter}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: url,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {NetworkConstants.ACCEPT: NetworkConstants.ACCEPT_TYPE},
    ),
  );
  if (adapter != null) dio.httpClientAdapter = adapter;
  return dio;
}
