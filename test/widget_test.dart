import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notificationsyst/features/notification/domain/entities/notice.dart';
import 'package:notificationsyst/features/notification/domain/entities/notice_failure.dart';
import 'package:notificationsyst/features/notification/domain/repositories/notice_repository.dart';
import 'package:notificationsyst/features/notification/presentation/controllers/notices_controller.dart';

class _FakeNoticeRepository implements NoticeRepository {
  bool failSaves = false;
  final List<Notice> items = [
    Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: 'Math class moves to 5 PM.',
      bodyBn: 'গণিত ক্লাস ৫টায় হবে।',
      publishedAt: DateTime(2026, 12, 11, 9, 45),
      isRead: false,
    ),
    Notice(
      id: 'n_002',
      category: NoticeCategory.exams,
      titleEn: 'Exam reminder',
      titleBn: 'পরীক্ষার অনুস্মারক',
      bodyEn: 'Model Test 2 tomorrow.',
      bodyBn: 'মডেল টেস্ট ২ আগামীকাল।',
      publishedAt: DateTime(2026, 12, 10, 16, 0),
      isRead: true,
    ),
  ];

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async =>
      unreadOnly ? items.where((n) => !n.isRead).toList() : List.of(items);

  @override
  Future<void> markAsRead(String id) async {
    if (failSaves) throw const NoticeFailure('save failed');
  }

  @override
  Future<void> markAsUnread(String id) async {
    if (failSaves) throw const NoticeFailure('save failed');
  }

  @override
  Future<int> markAllAsRead() async {
    if (failSaves) throw const NoticeFailure('save failed');
    return items.where((n) => !n.isRead).length;
  }

  @override
  Future<List<Notice>> resetReadState() async => List.of(items);
}

void main() {
  test(
    'NoticesController marks read optimistically and rolls back on failure',
    () async {
      final repo = _FakeNoticeRepository();
      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      await container.read(noticesControllerProvider.future);
      expect(container.read(unreadNoticeCountProvider), 1);

      // Failed save rolls back kindly
      repo.failSaves = true;
      final okFail = await container
          .read(noticesControllerProvider.notifier)
          .markAsRead('n_001');
      expect(okFail, isFalse);
      expect(container.read(unreadNoticeCountProvider), 1);

      // Successful save keeps read state
      repo.failSaves = false;
      final okPass = await container
          .read(noticesControllerProvider.notifier)
          .markAsRead('n_001');
      expect(okPass, isTrue);
      expect(container.read(unreadNoticeCountProvider), 0);
    },
  );
}
