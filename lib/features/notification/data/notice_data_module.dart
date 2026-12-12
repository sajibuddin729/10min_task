import '../../../helpers/helper_methods.dart';
import '../../../networks/dio/dio.dart';
import '../domain/repositories/notice_repository.dart';
import 'datasources/notice_local_storage.dart';
import 'datasources/notice_mock_adapter.dart';
import 'datasources/notice_remote_data_source.dart';
import 'repositories/notice_repository_impl.dart';

/// Wires the data layer together. Only `main.dart` calls this.
NoticeRepository createNoticeRepository() {
  final storage = NoticeLocalStorage(appData);
  final dio = buildDio(adapter: NoticeMockAdapter(storage));
  return NoticeRepositoryImpl(NoticeRemoteDataSource(dio));
}
