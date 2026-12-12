// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

/// Raw notice exactly as it comes from the (mock) API JSON.
@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  const factory NoticeDto({
    required String id,
    required String category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'published_at') required String publishedAt,
    @JsonKey(name: 'day_offset') @Default(0) int dayOffset,
    @JsonKey(name: 'is_read') required bool isRead,
    String? link,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  /// `published_at` is a time of day ("09:45:00"); `day_offset` says how many
  /// days before [serverTime] it was published.
  Notice toEntity(DateTime serverTime) {
    final parts = publishedAt.split(':').map(int.parse).toList();
    final published = DateTime(
      serverTime.year,
      serverTime.month,
      serverTime.day - dayOffset,
      parts[0],
      parts.length > 1 ? parts[1] : 0,
      parts.length > 2 ? parts[2] : 0,
    );
    return Notice(
      id: id,
      category: NoticeCategory.values.firstWhere(
        (c) => c.name == category,
        orElse: () => NoticeCategory.general,
      ),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: published,
      isRead: isRead,
      link: link,
    );
  }
}

/// `GET /notices` response: `{ server_time, notices: [...] }`.
@freezed
abstract class NoticesResponseDto with _$NoticesResponseDto {
  const factory NoticesResponseDto({
    @JsonKey(name: 'server_time') required String serverTime,
    @Default(<NoticeDto>[]) List<NoticeDto> notices,
  }) = _NoticesResponseDto;

  factory NoticesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticesResponseDtoFromJson(json);
}
