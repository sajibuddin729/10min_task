// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_filter_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeFilterController)
const noticeFilterControllerProvider = NoticeFilterControllerProvider._();

final class NoticeFilterControllerProvider
    extends $NotifierProvider<NoticeFilterController, NoticeFilter> {
  const NoticeFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeFilterControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeFilterControllerHash();

  @$internal
  @override
  NoticeFilterController create() => NoticeFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilter>(value),
    );
  }
}

String _$noticeFilterControllerHash() =>
    r'5de69266bed838a799001171795f99daa70d09a3';

abstract class _$NoticeFilterController extends $Notifier<NoticeFilter> {
  NoticeFilter build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<NoticeFilter, NoticeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilter, NoticeFilter>,
              NoticeFilter,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
