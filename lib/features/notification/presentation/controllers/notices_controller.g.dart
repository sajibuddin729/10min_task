// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the notice list and does optimistic read/unread updates with
/// rollback when the (mock) save fails.

@ProviderFor(NoticesController)
const noticesControllerProvider = NoticesControllerProvider._();

/// Holds the notice list and does optimistic read/unread updates with
/// rollback when the (mock) save fails.
final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, List<Notice>> {
  /// Holds the notice list and does optimistic read/unread updates with
  /// rollback when the (mock) save fails.
  const NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'd65995efa5160714db73926e0b72e82713710033';

/// Holds the notice list and does optimistic read/unread updates with
/// rollback when the (mock) save fails.

abstract class _$NoticesController extends $AsyncNotifier<List<Notice>> {
  FutureOr<List<Notice>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Notice>>, List<Notice>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Notice>>, List<Notice>>,
              AsyncValue<List<Notice>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

/// Unread badge count – updates instantly with optimistic changes and clears
/// cleanly while loading or showing an error view.

@ProviderFor(unreadNoticeCount)
const unreadNoticeCountProvider = UnreadNoticeCountProvider._();

/// Unread badge count – updates instantly with optimistic changes and clears
/// cleanly while loading or showing an error view.

final class UnreadNoticeCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Unread badge count – updates instantly with optimistic changes and clears
  /// cleanly while loading or showing an error view.
  const UnreadNoticeCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadNoticeCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadNoticeCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return unreadNoticeCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$unreadNoticeCountHash() => r'40816c52a77cc515d8baf727c61680f9ea8272fe';
