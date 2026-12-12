import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../gen/locale_keys.g.dart';
import '../../domain/entities/notice.dart';

part 'notice_filter_controller.g.dart';

enum NoticeFilter {
  all(LocaleKeys.filters_all),
  unread(LocaleKeys.filters_unread),
  exams(LocaleKeys.filters_exams),
  classes(LocaleKeys.filters_classes),
  general(LocaleKeys.filters_general);

  const NoticeFilter(this.labelKey);
  final String labelKey;

  bool matches(Notice n) => switch (this) {
    NoticeFilter.all => true,
    NoticeFilter.unread => !n.isRead,
    NoticeFilter.exams => n.category == NoticeCategory.exams,
    NoticeFilter.classes => n.category == NoticeCategory.classes,
    NoticeFilter.general => n.category == NoticeCategory.general,
  };
}

@Riverpod(keepAlive: true)
class NoticeFilterController extends _$NoticeFilterController {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter filter) => state = filter;
}
